import 'package:boulevardier/features/about/models/milestone_category.dart';
import 'package:boulevardier/features/about/models/milestone_geometry.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_group.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_rail.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_transition.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestoneLayout extends StatelessWidget {
  final MilestoneCategory? selectedCategory;
  final ValueChanged<MilestoneCategory> onCategorySelected;

  const AboutMilestoneLayout({
    required this.selectedCategory,
    required this.onCategorySelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // A resize or text-scale change invalidates both sets of measurements.
        return _MilestoneViewport(
          key: ValueKey(
            (
              constraints.maxWidth,
              MediaQuery.textScalerOf(context),
            ),
          ),
          width: constraints.maxWidth,
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
        );
      },
    );
  }
}

typedef _GroupId = (MilestoneCategory, bool);
typedef _MilestoneAnimation = ({
  MilestoneCategory? target,
  MilestoneGeometry from,
  MilestoneGeometry to,
});

class _MilestoneViewport extends StatefulWidget {
  final double width;
  final MilestoneCategory? selectedCategory;
  final ValueChanged<MilestoneCategory> onCategorySelected;

  const _MilestoneViewport({
    required this.width,
    required this.selectedCategory,
    required this.onCategorySelected,
    super.key,
  });

  @override
  State<_MilestoneViewport> createState() => _MilestoneViewportState();
}

class _MilestoneViewportState extends State<_MilestoneViewport>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late MilestoneCategory? _shownCategory;
  _MilestoneAnimation? _transition;
  bool _selectionPending = false;
  bool _transitionScheduled = false;

  final Map<_GroupId, GlobalKey> _groupKeys = {};
  final Map<_GroupId, GlobalKey> _dividerKeys = {};

  bool get _isTransitioning => _transition != null;
  MilestoneLayoutGeometry get _geometry =>
      MilestoneLayoutGeometry(widget.width);
  bool get _inputLocked =>
      _selectionPending ||
      _isTransitioning ||
      widget.selectedCategory != _shownCategory;

  @override
  void initState() {
    super.initState();
    _shownCategory = widget.selectedCategory;
    _controller = AnimationController(
      vsync: this,
      duration: AboutMilestoneTransition.duration,
    )..addStatusListener(_onAnimationStatus);
  }

  @override
  void didUpdateWidget(covariant _MilestoneViewport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedCategory != _shownCategory) {
      _scheduleTransition();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _selectCategory(MilestoneCategory category) {
    if (_inputLocked) return;

    setState(
      () {
        _selectionPending = true;
      },
    );
    widget.onCategorySelected(category);
    _scheduleTransition();
  }

  void _scheduleTransition() {
    if (_transitionScheduled || _isTransitioning) return;
    _transitionScheduled = true;

    // Read the offstage groups only after the latest layout has completed.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        _transitionScheduled = false;
        if (!mounted || _isTransitioning) return;

        final selected = widget.selectedCategory;
        if (selected == _shownCategory) {
          if (_selectionPending) {
            setState(
              () {
                _selectionPending = false;
              },
            );
          }
          return;
        }

        final from = _geometry.calculate(
          _shownCategory,
          _measureGroup,
        );
        final to = _geometry.calculate(
          selected,
          _measureGroup,
        );

        setState(
          () {
            _selectionPending = false;
            if (from == null || to == null) {
              // If a measurement is unavailable, use the natural layout rather
              // than animate with a guessed height or leave input locked.
              _shownCategory = selected;
              return;
            }
            _transition = (target: selected, from: from, to: to);
          },
        );

        if (_isTransitioning) {
          _controller.forward(
            from: 0,
          );
        }
      },
    );
  }

  void _onAnimationStatus(AnimationStatus status) {
    final transition = _transition;
    if (status != AnimationStatus.completed || transition == null || !mounted) {
      return;
    }

    setState(
      () {
        _shownCategory = transition.target;
        _transition = null;
      },
    );

    // An external selection made during the animation is handled once it ends.
    if (widget.selectedCategory != _shownCategory) {
      _scheduleTransition();
    }
  }

  MilestoneGroupMetrics? _measureGroup(
    MilestoneCategory category,
    bool isExpanded,
  ) {
    final id = (category, isExpanded);
    final group = _groupKeys[id]?.currentContext?.findRenderObject();
    final divider = _dividerKeys[id]?.currentContext?.findRenderObject();

    if (group is! RenderBox ||
        divider is! RenderBox ||
        !group.attached ||
        !divider.attached ||
        !group.hasSize ||
        !divider.hasSize) {
      return null;
    }

    final expectedWidth = isExpanded
        ? _geometry.expandedWidth
        : _geometry.overviewWidth(category);
    final dividerTop = divider
        .localToGlobal(
          Offset.zero,
          ancestor: group,
        )
        .dy;

    if (!group.size.height.isFinite ||
        (group.size.width - expectedWidth).abs() > 0.01 ||
        !dividerTop.isFinite) {
      return null;
    }

    return (height: group.size.height, dividerTop: dividerTop);
  }

  Widget _buildMeasurementGroup(MilestoneCategory category, bool isExpanded) {
    final id = (category, isExpanded);

    return SizedBox(
      width: isExpanded
          ? _geometry.expandedWidth
          : _geometry.overviewWidth(category),
      child: _buildGroup(
        category,
        isExpanded,
        key: _groupKeys.putIfAbsent(
          id,
          () => GlobalKey(),
        ),
        dividerKey: _dividerKeys.putIfAbsent(
          id,
          () => GlobalKey(),
        ),
      ),
    );
  }

  Widget _buildMeasurements() {
    // Both modes are laid out at their final width, independently of the
    // visible animation. Offstage children never paint or receive pointer hits.
    return Offstage(
      child: ExcludeFocus(
        child: ExcludeSemantics(
          child: TickerMode(
            enabled: false,
            child: Column(
              children: [
                for (final category in MilestoneCategory.values)
                  _buildMeasurementGroup(
                    category,
                    false,
                  ),
                for (final category in MilestoneCategory.values)
                  _buildMeasurementGroup(
                    category,
                    true,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRestingLayout(MilestoneCategory? selected) {
    if (selected == null) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final category in MilestoneCategory.values) ...[
            if (category != MilestoneCategory.values.first)
              const SizedBox(
                width: MilestoneLayoutGeometry.gap,
              ),
            SizedBox(
              width: _geometry.overviewWidth(category),
              child: Padding(
                padding: EdgeInsets.only(
                  top: category.topOffset,
                ),
                child: _buildGroup(
                  category,
                  false,
                ),
              ),
            ),
          ],
        ],
      );
    }

    return Stack(
      fit: StackFit.passthrough,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: MilestoneLayoutGeometry.railWidth,
          ),
          child: _buildGroup(
            selected,
            true,
          ),
        ),
        Positioned.fill(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final rails = _geometry.railRects(
                selected,
                constraints.maxHeight,
              );

              return Stack(
                children: [
                  for (final entry in rails.entries)
                    Positioned.fromRect(
                      rect: entry.value,
                      child: AboutMilestoneRail(
                        label: entry.key.label,
                        color: entry.key.color,
                        onPressed: () => _selectCategory(entry.key),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildExpandedContent() {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
              SizedBox(
                height: 16,
              ),
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
              SizedBox(
                height: 16,
              ),
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
            ],
          ),
        ),
        SizedBox(
          width: 32,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
              SizedBox(
                height: 16,
              ),
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
              SizedBox(
                height: 16,
              ),
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGroup(
    MilestoneCategory category,
    bool isExpanded, {
    Key? key,
    Key? dividerKey,
  }) {
    return AboutMilestoneGroup(
      key: key,
      dividerKey: dividerKey,
      title: category.label,
      color: category.color,
      isExpanded: isExpanded,
      onTogglePressed: () => _selectCategory(category),
      children: isExpanded
          ? [_buildExpandedContent()]
          : const [
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
              SizedBox(
                height: 16,
              ),
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
            ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final transition = _transition;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IgnorePointer(
          ignoring: _inputLocked,
          child: ExcludeFocus(
            excluding: _inputLocked,
            child: ExcludeSemantics(
              excluding: _inputLocked,
              child: transition != null
                  ? AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) => AboutMilestoneTransition(
                        from: transition.from,
                        to: transition.to,
                        progress: _controller.value,
                        outgoing: _buildRestingLayout(_shownCategory),
                        incoming: _buildRestingLayout(transition.target),
                      ),
                    )
                  : _buildRestingLayout(_shownCategory),
            ),
          ),
        ),
        _buildMeasurements(),
      ],
    );
  }
}
