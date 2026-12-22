# 티베트어 성경 앱 배포 절차

## 한눈에 보기

| 무엇을 바꿨나 | 고칠 파일 | DB 버전 올림? |
| --- | --- | --- |
| 본문 (오타 등) | `assets/bible.db` | ✅ 올림 (+1) |
| 외래어 | `assets/words.txt` → 변환 | ❌ 안 올림 |
| 코드 / 화면 | `lib/...` | ❌ 안 올림 |

어떤 경우든 `pubspec.yaml`의 앱 버전은 매번 올린다.

---

## 0. 빌드 전 준비 (처음 한 번 / 새 컴퓨터에서)

release 서명 키 파일 두 개가 있어야 빌드된다. 두 파일은 git에 올라가지 않는다.

- `android/key.properties`
- `android/app/tibetan-release.keystore`

> ⚠️ **이 두 파일을 잃어버리면 기존 앱 위에 업데이트 설치를 할 수 없다.** 그러면 사용자가 앱을 지우고 다시 설치해야 해서 북마크·하이라이트·기록이 모두 사라진다. 구글 드라이브 등 안전한 곳에 꼭 백업해 둘 것.

다른 컴퓨터에서 빌드할 때는 백업해 둔 두 파일을 위 위치에 복사한다. 파일이 없으면 release 빌드가 오류를 내며 멈춘다. 다른 키로 잘못 서명된 APK가 만들어지는 걸 막기 위해서다.

---

## 1. 본문을 수정했을 때만

1. 수정한 `bible.db`를 `assets/bible.db`에 덮어쓴다.
2. `lib/database_helper.dart`에서 버전을 1 올린다.

```dart
static const int bibleDbVersion = 13; // → 14
```

앱이 실행되면 저장된 버전과 비교한다. 새 버전이 더 높으면 기존 `bible.db`를 지우고 새 파일을 복사한다. `user.db`(북마크·하이라이트·기록)는 건드리지 않는다.

---

## 2. 외래어를 수정했을 때만

1. `assets/words.txt`만 고친다. 한 줄에 단어 하나씩 쓴다.
   - `foreign_words.json`은 직접 고치지 않는다. 다음 변환 때 덮어써져서 고친 내용이 사라진다.
2. 프로젝트 최상위 폴더에서 실행한다.

```bash
dart run tool/convert.dart
```

3. "완료!"가 나오면 VS Code 소스 제어 탭에서 `foreign_words.json`이 바뀌었는지 확인한다.
4. DB 버전은 올리지 않는다. JSON은 앱을 켤 때마다 새로 읽는다.

---

## 3. 앱 버전 올리기 (매번)

`pubspec.yaml`

```yaml
version: 1.0.1+2   # → 1.0.2+3
```

- 앞부분(`1.0.2`)은 사용자에게 보이는 버전이다.
- `+` 뒤 숫자는 내부 빌드 번호다. 매번 1씩 올린다.

---

## 4. git 커밋

배포할 APK와 소스가 일치하도록 빌드 전에 커밋한다.

---

## 5. 빌드

프로젝트 최상위 폴더(`pubspec.yaml`이 있는 폴더)에서 순서대로 실행한다.

```bash
flutter clean
```

```bash
flutter pub get
```

```bash
flutter build apk --release
```

만들어진 파일: `build/app/outputs/flutter-apk/app-release.apk`

---

## 6. 배포 전 테스트

- [ ] **이전 버전이 깔린 폰에** 앱을 지우지 않고 새 APK를 덮어쓰기 설치
- [ ] 수정한 본문 오타가 반영됐는지 확인
- [ ] 외래어 강조가 정상인지 확인
- [ ] 기존 북마크·하이라이트·기록이 남아 있는지 확인
- [ ] 장 이동, 검색, 읽기 기록 등 주요 기능 확인

---

## 7. 배포 (GitHub 릴리스)

APK는 GitHub 저장소의 **Releases** 페이지에 올린다. README의 다운로드 안내도 이 페이지를 가리킨다.

### 7-1. APK 이름 바꿔서 복사

`app-release.apk`는 이름만으로 버전을 알 수 없으니, `pubspec.yaml`의 앱 버전을 붙여 복사한다.

```bash
cp build/app/outputs/flutter-apk/app-release.apk ~/Desktop/tibetan_bible_v1.0.2.apk
```

### 7-2. 릴리스 만들기

1. https://github.com/yooneerum/tibetan_bible_app 접속
2. 오른쪽 **Releases** → **Draft a new release**
3. **Choose a tag**: `v` + 앱 버전 (예: `v1.0.2`) 입력 → **Create new tag ... on publish** 선택. Target은 `main` 그대로 둔다.
   - 4단계에서 커밋한 뒤 **푸시까지 했는지** 먼저 확인한다. 태그는 GitHub에 올라가 있는 최신 커밋에 붙는다.
4. **Release title**: 예) `v1.0.2 (본문 v14)`
5. **설명**: 이번에 바뀐 내용. `수정사항 워드파일/verN.docx` 메모를 참고한다.

```
- 본문 맞춤법 수정
- 외래어 표시 수정

기존 앱 위에 그대로 설치하면 업데이트되며, 북마크·하이라이트·기록은 유지됩니다.
```

6. **Attach binaries** 상자에 7-1의 APK를 끌어다 놓고, 업로드가 끝날 때까지 기다린다.
7. **Publish release** 클릭. 발행하면 누구나 볼 수 있으니 누르기 전에 한 번 더 확인한다.

### 7-3. 사용자 안내

사용자에게는 **기존 앱을 지우지 말고 그 위에 설치**하라고 안내한다. 지우고 설치하면 북마크·하이라이트·기록이 사라진다.

### 참고: 버전과 태그 맞추기

| 무엇 | 어디 | 예 |
| --- | --- | --- |
| 앱 버전 | `pubspec.yaml` | `1.0.2+14` |
| 릴리스 태그 | GitHub Releases | `v1.0.2` |
| APK 파일 이름 | 7-1 | `tibetan_bible_v1.0.2.apk` |
| 본문 DB 버전 | `lib/database_helper.dart` | `14` (본문을 고쳤을 때만 올림) |

같은 태그로 릴리스를 두 번 만들 수는 없다. 새로 배포할 때는 `pubspec.yaml` 앱 버전을 먼저 올리고, 그 버전으로 태그를 만든다.
