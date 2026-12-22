# Godot Game Template

## 1. 템플릿 소개

Godot 게임을 시작할 때 복사해서 사용하는 최소 프로젝트입니다. 기본 화면, GUT 단위 테스트, GitHub Actions 검증 환경을 포함합니다. 게임 규칙이나 샘플 게임 로직은 포함하지 않습니다.

## 2. 개발 환경 및 버전

- Windows 11 (로컬 실행 안내 기준)
- Godot 4.7.2 Standard
- GUT 9.7.1
- Git 및 GitHub Actions

## 3. 새 게임 프로젝트 시작

템플릿 저장소에서 **Use this template**을 선택해 새 저장소를 만들거나, 로컬 템플릿 폴더를 새 게임 폴더로 복사합니다. 새 프로젝트에서 프로젝트 이름, `project.godot`, `icon.svg`, README를 새 게임에 맞게 변경합니다. 씬과 스크립트도 게임에 맞춰 확장합니다.

## 4. Godot 프로젝트 열기

Godot Project Manager에서 **Import**를 선택하고 새 폴더의 `project.godot`을 지정합니다. 또는 PowerShell에서 실행합니다.

```powershell
godot --editor --path 'C:\GodotProjects\my-new-game'
```

## 5. 게임 실행

Godot 편집기에서 F5로 메인 씬을 실행하거나 템플릿 스크립트를 사용합니다.

```powershell
Set-Location 'C:\GodotProjects\my-new-game'
.\run_game.ps1
```

기존 설치 경로를 자동으로 사용합니다. 다른 실행 파일은 `-GodotPath` 또는 `GODOT_BIN` 환경 변수로 지정할 수 있습니다.

```powershell
.\run_game.ps1 -GodotPath 'C:\Tools\Godot_v4.7.2-stable_win64_console.exe'
$env:GODOT_BIN = 'C:\Tools\Godot_v4.7.2-stable_win64_console.exe'
.\run_game.ps1
```

## 6. GUT 테스트 실행

프로젝트 루트에서 모든 `test/unit` 테스트를 실행합니다.

```powershell
.\run_tests.ps1
.\run_tests.ps1 -GodotPath 'C:\Tools\Godot_v4.7.2-stable_win64_console.exe'
```

스크립트는 `$PSScriptRoot`를 프로젝트 경로로 사용하고 GUT CLI를 실행합니다. `GODOT_BIN` 환경 변수도 사용할 수 있습니다.

## 7. Headless Smoke Test

화면 없이 프로젝트를 3 프레임 실행해 시작 오류를 확인합니다.

```powershell
.\run_game.ps1 -HeadlessSmoke
```

## 8. Git 초기화 및 GitHub 연결

새 게임 폴더에서 Git 저장소를 초기화하고 첫 커밋을 만듭니다.

```powershell
Set-Location 'C:\GodotProjects\my-new-game'
git init -b main
git add .
git commit -m "Initial Godot game template"
```

GitHub에서 새 저장소를 만들 때 README, `.gitignore`, License 자동 생성 옵션은 선택하지 않아 빈 저장소로 만듭니다. 아래 URL의 `USERNAME`과 `REPOSITORY`는 실제 GitHub 사용자 또는 조직 이름과 저장소 이름으로 바꿉니다.

```powershell
git remote add origin https://github.com/USERNAME/REPOSITORY.git
git push -u origin main
```

## 9. GitHub Actions 및 Template Repository

GitHub Actions는 `main` 브랜치에 대한 push와 pull request에서 단일 Ubuntu job으로 실행됩니다. Godot 4.7.2 및 GUT 9.7.1을 확인하고 Headless Import → GUT CLI 테스트 → Headless Smoke Test 순서로 실행합니다.

템플릿 저장소를 만들려면 먼저 GitHub에 저장소를 생성하고 이 프로젝트 파일을 `main` 브랜치에 push합니다. 저장소 페이지에서 **Settings → General → Template repository**를 켭니다. 그러면 저장소에 접근 가능한 사용자가 **Use this template**으로 새 저장소를 만들 수 있습니다.

## 10. 새 게임에서 수정할 파일

- `project.godot`: 프로젝트 이름과 게임 설정
- `icon.svg`: 새 게임 아이콘
- `scenes/main.tscn`: 메인 화면과 씬 구성
- `scripts/main.gd`: 메인 씬 동작
- `scenes/`, `scripts/`: 새 게임 씬과 로직
- `test/unit/test_example.gd`: 기본 예제 테스트를 실제 게임 테스트로 교체
- `README.md`: 새 게임의 설명 및 실행 안내
- `.github/workflows/gut-tests.yml`: 필요하면 브랜치 정책과 CI 설정 변경

## 11. Git 제외 규칙

`.gitignore`는 Godot의 `.godot/` 캐시와 `android/` 생성 폴더, Windows/macOS 메타데이터, 개인 VS Code 설정, 로컬 build/export 출력물, keystore 및 인증서 파일을 제외합니다. `.uid`와 `.import` 파일은 제외하지 않으며, 팀에서 공유할 수 있는 `.vscode/extensions.json`도 유지합니다. `export_presets.cfg`는 프로젝트별 공유 필요성이 있어 기본 제외하지 않습니다. 그 파일에 비밀 값을 저장하지 말고 민감한 설정과 키 파일을 저장소에 추가하지 마세요.

## 12. 라이선스

템플릿 자체는 루트 `LICENSE`의 MIT License로 배포합니다. 포함된 GUT는 `addons/gut/LICENSE.md`의 자체 MIT License 및 기존 저작권 고지를 따릅니다. 다른 서드파티 에셋이나 플러그인을 추가하면 각각의 라이선스를 별도로 확인하고 고지를 보존하세요.
