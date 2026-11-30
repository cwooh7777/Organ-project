# 인체 4대 기관계 학습·시뮬레이션 웹앱

2022 개정 교육과정에 맞춰 중학교 과학 또는 고등학교 생명과학 수준으로 인체의 소화계·순환계·호흡계·배설계를 탐색하고, AnythingLLM 에이전트와 연결해 질문하는 웹앱입니다.

## 학습 기능

- 채팅창에서 **중학교 과학 / 고등학교 생명과학** 설명 수준을 선택할 수 있습니다. 선택한 수준은 채팅, 기관 카드, 내장 시뮬레이터, AI 생성 시뮬레이션에 적용됩니다.
- 중학교 모드는 쉬운 인과관계와 교과서 표현을 사용하며 고등학교 전문 용어를 피합니다. 고등학교 모드는 핵심 개념에서 필요한 생리 기전과 기관계 통합으로 설명을 확장합니다.
- 기관 카드는 수준에 맞는 구조·기능, 다른 기관계와의 연결, 오개념 확인 내용을 보여 줍니다.
- 내장 시뮬레이터와 AI 생성 시뮬레이션은 학습 수준에 맞는 표현을 사용합니다. 표시되는 계산값은 실제 인체 측정값이나 진단값이 아니라 원리를 보여 주는 모형값입니다.
- AnythingLLM에서 실제로 검색된 RAG 문맥을 우선 참고하고, API가 제공한 출처가 있을 때 화면에 문서명을 표시합니다. 검색되지 않은 자료나 페이지를 출처로 만들어내지 않도록 안내합니다.

## AnythingLLM 설정

1. AnythingLLM에서 사용할 LLM 제공자와 모델, 임베더를 설정합니다.
2. 튜터 워크스페이스의 채팅 시스템 프롬프트를 [SYSTEM_PROMPT_TUTOR.md](SYSTEM_PROMPT_TUTOR.md)의 최신 내용으로 갱신합니다.
3. 에이전트 모드에서 사용할 도구를 워크스페이스에 설정합니다.
4. 교재 문서를 워크스페이스에 업로드하고 임베딩한 뒤 채팅 검색이 가능한지 확인합니다.
5. Developer API 키를 발급합니다. 키는 코드나 저장소에 넣지 말고 배포 환경의 비밀 변수로 관리합니다.

저장소의 프롬프트 파일이 변경되어도 기존 AnythingLLM 워크스페이스 설정은 자동으로 바뀌지 않습니다. 위 시스템 프롬프트를 AnythingLLM 채팅 설정에 다시 붙여넣고 저장해야 합니다. 앱은 채팅마다 선택된 수준과 RAG 출처 사용 규칙을 요청에 함께 전달합니다.

## 로컬 실행

`.env` 파일을 만들고 아래 변수를 설정합니다.

```env
ANYTHINGLLM_URL=http://localhost:3001
ANYTHINGLLM_API_KEY=<AnythingLLM Developer API key>
ANYTHINGLLM_WORKSPACE_SLUG=<workspace slug>
SIM_WORKSPACE_SLUG=
PORT=8765
```

`start.bat`을 실행한 뒤 `http://127.0.0.1:8765`에 접속합니다.

## Railway 배포

웹앱과 AnythingLLM을 같은 Railway 프로젝트에 배치하고, 웹앱 서비스 Variables에 다음 값을 설정합니다.

```env
ANYTHINGLLM_URL=http://${{AnythingLLM.RAILWAY_PRIVATE_DOMAIN}}:3001
ANYTHINGLLM_API_KEY=<AnythingLLM Developer API key>
ANYTHINGLLM_WORKSPACE_SLUG=<workspace slug>
SIM_WORKSPACE_SLUG=<optional; defaults to the chat workspace>
PORT=8765
```

Railway에서는 `cwooh7777/Organ-project`의 루트 `Dockerfile`로 웹앱을 빌드합니다. API 키와 실제 워크스페이스 슬러그는 저장소에 커밋하지 마세요.

## 프롬프트 파일

- [SYSTEM_PROMPT_TUTOR.md](SYSTEM_PROMPT_TUTOR.md): 수준 맞춤 튜터 응답, RAG 출처 규칙, 오개념 교정과 시각화 태그
- [SYSTEM_PROMPT_SIM.md](SYSTEM_PROMPT_SIM.md): 중·고등 수준에 맞춘 AI 생성 시뮬레이션 규칙
