#!/usr/bin/env bash

set -euo pipefail

FLUTTER_SDK_DIR="/home/codespace/flutter"
FLUTTER_CHANNEL="stable"

# Flutter에 필요한 Linux 패키지 중 누락된 패키지만 설치한다.
packages=(curl git git-lfs unzip xz-utils zip libglu1-mesa)
missing_packages=()

for package in "${packages[@]}"; do
  if [[ "$(dpkg-query -W -f='${Status}' "$package" 2>/dev/null || true)" != "install ok installed" ]]; then
    missing_packages+=("$package")
  fi
done

if (( ${#missing_packages[@]} > 0 )); then
  sudo apt-get update
  sudo apt-get install -y --no-install-recommends "${missing_packages[@]}"
fi

# 현재 저장소의 Git LFS 설정과 Hook을 초기화한다.
git lfs install --local

# SDK가 이미 설치되어 있다면 재다운로드하지 않는다.
if [[ ! -x "$FLUTTER_SDK_DIR/bin/flutter" ]]; then
  if [[ -e "$FLUTTER_SDK_DIR" || -L "$FLUTTER_SDK_DIR" ]]; then
    echo "Flutter 경로가 이미 존재하지만 SDK를 찾을 수 없습니다: $FLUTTER_SDK_DIR" >&2
    exit 1
  fi

  git clone --depth 1 --single-branch --branch "$FLUTTER_CHANNEL" \
    https://github.com/flutter/flutter.git "$FLUTTER_SDK_DIR"
fi

# Web 개발에 필요한 캐시를 준비하고 설치된 버전을 확인한다.
"$FLUTTER_SDK_DIR/bin/flutter" precache --web
"$FLUTTER_SDK_DIR/bin/flutter" --version
