![Boulevardier — A FINGERISSUE project](docs/images/readme-banner.png)

<div align="center">

**Beyond the code, behind the creator.**

Flutter · Dart · Personal Website · In Development

[About the project](#about-boulevardier) · [Development](#development) · [Velog](https://velog.io/@fingerissue/posts)

</div>

## About Boulevardier

Boulevardier는 FINGERISSUE의 개인 홈페이지 프로젝트입니다.

지금까지 만들어 온 것들을 소개하고, 좋아하는 것들과 생각을 기록하며, 새로운 작업을 하나씩 더해 나가는 공간입니다. 개발과 디자인, 콘텐츠 제작을 함께 고민하며 직접 만들어 가고 있습니다.

## Inside Boulevardier

| Page | Description | Status |
| --- | --- | --- |
| **HOME** | 홈페이지의 첫인상과 주요 콘텐츠 | UI 구현 중 |
| **ABOUT** | FINGERISSUE에 대한 소개와 주요 이력 | UI 및 콘텐츠 작업 중 |
| **WORKS** | 프로젝트와 결과물 | 개발 예정 |
| **JOURNAL** | 생각과 제작 과정에 관한 기록 | 개발 예정 |

## Tech Stack

| Layer | Technology | Status |
| --- | --- | --- |
| Frontend | Flutter · Dart | 개발 중 |
| Backend | Rust | 개발 예정 |
| Database | PostgreSQL | 도입 예정 |

## Development

GitHub Codespaces와 Dev Container를 지원합니다. 로컬 환경에서는 Flutter SDK가 필요합니다.

### Run

저장소 루트에서 실행합니다.

```bash
cd frontend
flutter pub get
cd ..
bash scripts/frontend_dev.sh
```

웹 개발 서버는 포트 `8080`에서 실행됩니다.

### Check

```bash
cd frontend
flutter analyze
flutter test
```

프런트엔드 소스는 [`frontend/`](frontend/)에 있으며, 개발에 사용하는 스크립트는 [`scripts/`](scripts/)에 있습니다.

## Behind the Scenes

프로젝트 이름을 정하는 순간부터 기획, 디자인, 개발까지. Boulevardier를 만들어 가는 이야기는 Velog에 기록하고 있습니다.

**[FINGERISSUE on Velog ↗](https://velog.io/@fingerissue/posts)**

---

<div align="center">

*A FINGERISSUE project.*

</div>
