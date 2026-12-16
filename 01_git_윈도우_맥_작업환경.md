# 01. Git으로 윈도우 PC ↔ 맥북 오가며 작업하기

> 작성일: 2026-12-16
> 목표: 앱 하나를 만들면서 취업 대비 공부하기. 윈도우 PC와 맥북을 번갈아 쓰기.
> 도우미: Claude, ChatGPT, Gemini (공부·코딩 도우미 용도)

---

## 1. 큰 그림

코드를 **GitHub 저장소 하나**에 두고, 두 기기가 그걸 주고받는다.

```
 [윈도우 PC]  --push-->  [GitHub 저장소]  --pull-->  [맥북]
 [윈도우 PC]  <--pull--  [GitHub 저장소]  <--push--  [맥북]
```

C에 비유하면:
- **저장소(repository)**: 프로젝트 폴더 전체 + 모든 변경 기록이 담긴 곳
- **commit**: 지금 상태를 스냅샷으로 저장하는 것 (변경 기록 1건)
- **push**: 내 컴퓨터의 commit들을 GitHub로 올리기
- **pull**: GitHub에 있는 최신 commit들을 내 컴퓨터로 받기
- **clone**: GitHub 저장소를 처음으로 통째로 복사해 오기 (기기마다 딱 한 번)

준비물: 두 기기 모두 **Git + VS Code**, 그리고 **GitHub 계정** (이미 있음 ✅)

---

## 2. 내가 물어본 것과 답

### Q1. 맥북이랑 왔다갔다 하면서 작업하려면?
- 코드를 GitHub 저장소에 두고, 각 기기에서 clone 한다.
- 작업 시작할 때 `git pull`, 끝낼 때 `git add` → `git commit` → `git push`.
- 윈도우와 맥은 줄바꿈 문자가 다르다 (윈도우 `\r\n`, 맥 `\n`).
  윈도우에서 `core.autocrlf true` 설정으로 문제를 막는다.

### Q2. VS Code 터미널에서 해도 돼?
- **된다.** 단, Git 프로그램이 설치돼 있어야 한다.
- 확인: `git --version`
- 설치: 윈도우는 https://git-scm.com , 맥은 터미널에서 `xcode-select --install`

### Q3. (확인 결과) 윈도우 PC에 Git 있음
```
git version 2.53.0.windows.1
```
- 이때 터미널은 `(.venv)` 가상환경이 켜진 상태였고, 위치는 `C:\Users\USER\OneDrive\Desktop\project`.
- `(.venv)`는 Python 가상환경 표시일 뿐, Git 사용에는 영향 없음.

### Q4. user.name / user.email 은 내 GitHub 계정 걸로 해야 해?
- **맞다.** 본인 GitHub 계정의 이름과 이메일을 넣는다.
- 특히 이메일은 **GitHub에 등록된 이메일**이어야 커밋이 내 계정(잔디)에 연결된다.
  - GitHub → Settings → Emails 에서 확인 가능
  - 이메일 공개가 싫으면 거기 나오는 `xxxx@users.noreply.github.com` 주소를 써도 된다.

### Q5. GitHub 저장소는 project1 폴더 터미널에서 만들어야 해?
- **아니다.** 저장소는 **GitHub 웹사이트**에서 만든다.
- 그 다음, 코드를 둘 폴더의 터미널에서 `git clone 저장소주소` 하면
  그 폴더 안에 **저장소 이름으로 된 폴더**가 새로 생긴다.
  - 예: `C:\dev` 에서 clone → `C:\dev\내저장소이름\` 생성

### ⚠️ 주의: OneDrive 폴더 안에 코드 두지 않기
- 지금 `project` 폴더는 OneDrive 안(`...\OneDrive\Desktop\...`)에 있다.
- OneDrive 동기화와 Git이 같은 파일을 동시에 건드리면 파일이 꼬일 수 있다.
- **추천**: 코드는 OneDrive 밖(예: `C:\dev`)에 두고, 기기 간 이동은 **Git으로만**.
- 이 공부 노트(project1)는 OneDrive에 둬도 괜찮다.

---

## 3. 윈도우 PC에서 할 일 (최초 1회)

1. Git 설치 확인 ✅ (`git version 2.53.0.windows.1`)
2. 사용자 정보 설정
   ```bash
   git config --global user.name "내GitHub이름"
   git config --global user.email "GitHub에등록된이메일"
   git config --global core.autocrlf true
   ```
   확인: `git config --global --list`
3. GitHub 웹에서 저장소 만들기
   - 오른쪽 위 **+** → **New repository**
   - 저장소 이름 입력
   - **Add a README** 체크
   - **.gitignore** → `Python` 선택 (→ `.venv` 같은 가상환경 폴더가 자동으로 제외됨)
   - Create repository
4. 저장소 주소 복사 (초록색 **Code** 버튼 → HTTPS 주소)
5. 코드 둘 폴더에서 clone
   ```bash
   mkdir C:\dev
   cd C:\dev
   git clone https://github.com/내아이디/저장소이름.git
   ```
6. VS Code에서 `C:\dev\저장소이름` 폴더 열기

---

## 4. 맥북에서 할 일 (최초 1회)

1. Git 확인: 터미널에서 `git --version`
   - 없다고 나오면 `xcode-select --install`
2. 사용자 정보 설정 (윈도우와 **같은** 이름·이메일)
   ```bash
   git config --global user.name "내GitHub이름"
   git config --global user.email "GitHub에등록된이메일"
   git config --global core.autocrlf input
   ```
   (맥은 `input` 으로 두면 됨. 윈도우만 `true`)
3. 코드 둘 폴더에서 clone
   ```bash
   mkdir -p ~/dev
   cd ~/dev
   git clone https://github.com/내아이디/저장소이름.git
   ```
4. VS Code에서 `~/dev/저장소이름` 폴더 열기

> 처음 push 할 때 GitHub 로그인 창이 뜰 수 있다. 브라우저로 로그인하면 된다.

---

## 5. 매일 작업 체크리스트 (두 기기 공통)

**시작할 때**
- [ ] 저장소 폴더로 이동 (`cd C:\dev\저장소이름` 또는 `cd ~/dev/저장소이름`)
- [ ] `git pull` ← 다른 기기에서 한 작업 받아오기 (가장 중요!)

**끝낼 때**
- [ ] `git status` ← 뭐가 바뀌었는지 확인
- [ ] `git add .` ← 바뀐 파일 전부 커밋 대상으로 올리기
- [ ] `git commit -m "무엇을 했는지 한 줄"` ← 스냅샷 저장
- [ ] `git push` ← GitHub로 올리기

> 기기를 바꾸기 전에 **push**, 바꾼 다음 **pull**. 이 두 개만 지켜도 충돌이 거의 안 생긴다.

---

## 6. 다음에 할 일

- [ ] 윈도우: `git config --global user.name / user.email / core.autocrlf true` 설정
- [ ] GitHub 웹에서 새 저장소 만들기 (README 체크, .gitignore = Python)
- [ ] 윈도우: `C:\dev` 만들고 그 안에서 `git clone`
- [ ] 윈도우: 테스트로 파일 하나 수정 → add / commit / push 해보기
- [ ] 맥북: `git --version` 확인, config 설정, `~/dev` 에서 clone
- [ ] 맥북: `git pull` 로 윈도우에서 올린 변경이 보이는지 확인
- [ ] 앱 종류와 기술 스택 정하기
