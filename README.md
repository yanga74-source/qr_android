# Smart QR Android WebView App

`https://nanalab.kr/qr` 사이트를 **전체화면(Immersive Fullscreen)**으로 실행하는 안드로이드 WebView 앱 프로젝트입니다.  
로컬 PC에 안드로이드 스튜디오(Android Studio)가 없어도 **GitHub Actions**만으로 APK를 자동 빌드할 수 있도록 구성되어 있습니다.

## 주요 기능

- **전체화면(Immersive Mode)**: 상단 상태바와 하단 내비게이션 바를 숨겨 노치/펀치홀 기기에서도 꽉 찬 화면으로 표시됩니다.
- **QR 코드 이미지 저장 지원**: `nanalab.kr/qr`에서 생성된 QR 코드를 터치하면 안드로이드 기기의 갤러리(`Pictures/SmartQR`)에 바로 저장됩니다.
- **전용 앱 아이콘 포함**: 사이트 디자인(보라~핑크 그라데이션)에 맞춘 전용 아이콘과 Android Adaptive Icon(전 해상도 `mdpi`~`xxxhdpi`, Material You 모노크롬 포함)이 적용되어 있습니다.
- **네트워크 오류 화면 & 뒤로가기 처리**: 오프라인 상태 시 재시도 화면을 보여주고, 뒤로가기 버튼 2회 터치로 안전하게 종료됩니다.

## GitHub Actions로 APK 빌드하는 방법

안드로이드 스튜디오 설치 없이 GitHub에 올리기만 하면 바로 APK 파일이 생성됩니다.

### 1. GitHub 저장소 생성 및 업로드

GitHub에서 새 저장소(Repository)를 만든 뒤, 이 폴더에서 아래 명령어를 실행합니다.

```bash
git init
git add .
git commit -m "Initial Smart QR Android WebView app"
git branch -M main
git remote add origin https://github.com/<본인아이디>/<저장소이름>.git
git push -u origin main
```

### 2. APK 다운로드

1. GitHub 저장소 상단의 **Actions** 탭을 클릭합니다.
2. **Build Android APK** 워크플로 실행이 완료(초록색 체크)될 때까지 약 1~3분 기다립니다.
3. 완료된 실행 항목을 클릭하고 하단 **Artifacts** 섹션에서 **`SmartQR-debug-APK`**를 다운로드합니다.
4. 압축을 풀면 나오는 `SmartQR-debug.apk`를 안드로이드 스마트폰으로 옮겨 설치합니다.
   - 필요할 때 **Actions → Build Android APK → Run workflow** 버튼으로 수동 빌드도 가능합니다.

## (선택) Google Play 스토어용 릴리즈 서명 빌드

추후 Play 스토어 배포용 서명 APK/AAB가 필요하면 GitHub 저장소의 **Settings → Secrets and variables → Actions**에 아래 4개 시크릿을 등록하세요. 시크릿이 등록되면 워크플로가 자동으로 `SmartQR-release.apk`와 `SmartQR-release.aab`도 함께 생성합니다.

- `KEYSTORE_BASE64`: `.jks` 키스토어 파일을 Base64로 인코딩한 문자열
- `KEYSTORE_PASSWORD`: 키스토어 비밀번호
- `KEY_ALIAS`: 키 별칭
- `KEY_PASSWORD`: 키 비밀번호

## 프로젝트 구조

```text
.
├── .github/workflows/build-android.yml   # GitHub Actions 자동 빌드 설정
├── assets/store-icon-512.png             # 512x512 앱 아이콘 원본(스토어용)
├── app/
│   ├── build.gradle.kts                  # 앱 모듈 Gradle 설정 (SDK 35, minSdk 24)
│   ├── proguard-rules.pro                # 릴리즈 난독화 예외 규칙
│   └── src/main/
│       ├── AndroidManifest.xml           # 권한 및 전체화면 액티비티 설정
│       ├── java/kr/nanalab/smartqr/
│       │   └── MainActivity.kt           # 전체화면 WebView + QR 이미지 저장 구현
│       └── res/
│           ├── drawable/                 # 아이콘 배경 그라데이션 & 버튼 스타일
│           ├── layout/activity_main.xml  # WebView / 로딩 / 오프라인 화면 레이아웃
│           ├── mipmap-*/                 # 해상도별 앱 아이콘 & Adaptive Icon
│           └── values/                   # 색상, 문자열, 전체화면 테마
├── build.gradle.kts                      # 루트 Gradle 설정
├── settings.gradle.kts                   # 프로젝트 모듈 설정
└── gradle.properties                     # Gradle 옵션
```
