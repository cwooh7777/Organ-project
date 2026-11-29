# 인체 4대 기관계 AI 학습 & 시뮬레이션 웹앱 (Gemini 4 Hydrogen 최적화 v2)

Docker로 실행 중인 **AnythingLLM (Gemini 4 Hydrogen 연동)**과 로컬 **Node.js 서버**를 연결해 구동하는 고등학교 생명과학Ⅰ 학습 페이지입니다.

## v2 (Gemini 4 Hydrogen 최적화) 주요 개선 사항

1. **무료 API 등급(Free Tier) 호출 한도 보호 모드 기본 적용**
   - 우측 채팅창 상단에서 **`절약 채팅(RAG)`**(질문당 API 1회 호출 + 업로드 논문 자동 검색)과 **`에이전트(도구)`**(웹검색·OpenAlex 포함)를 클릭 한 번으로 전환할 수 있습니다.
   - 무료 API 한도 초과(429 / Quota exceeded)나 `limit: 0` 오류 발생 시 원인과 해결 방법을 한글로 정확히 안내합니다.
2. **Gemini 4 Hydrogen 추론(`<think>`) 출력 자동 정리**
   - 모델이 추론 과정 태그를 함께 출력하더라도 채팅 본문과 시뮬레이션 HTML 코드에서 자동으로 제거하여 화면·코드 깨짐을 방지합니다.
3. **Windows `.env` 설정 오류 자동 방어**
   - Windows 메모장 UTF-8 BOM 저장으로 인한 `.env` 인식 실패 버그 수정
   - 워크스페이스 Slug 칸에 실수로 `http://localhost:3001/workspace/...` 전체 주소를 붙여넣어도 자동으로 슬러그만 추출
   - 접속 시 API 키뿐만 아니라 **워크스페이스 존재 여부**까지 `/api/health`에서 즉시 진단
4. **시뮬레이션 캐싱 & RAG 출처 배지 표시**
   - 이미 생성한 시뮬레이션 주제는 브라우저에 캐시되어 불필요한 API 재호출을 막고, 원할 때만 `다시 생성`으로 새로 만들 수 있습니다.
   - AnythingLLM이 RAG 문서에서 검색해 답변한 경우 답변 아래에 참고 문서 출처 배지를 함께 표시합니다.

## AnythingLLM 설정 체크리스트 (Gemini 4 Hydrogen)

1. **Docker Desktop**에서 `anythingllm` 컨테이너(포트 `3001`) 실행 → `http://localhost:3001` 접속
2. **좌측 하단 스패너(인스턴스 설정):**
   - `AI 제공자 → LLM`: **Gemini** / Google AI Studio API 키 / **`gemini-4-hydrogen`**
   - `AI 제공자 → 임베더`: `AnythingLLM Embedder` → **`multilingual-e5-small`**
   - `AI 제공자 → 텍스트 분할과 청킹`: 청크 크기 **`1000`**, 겹침 **`200`**
   - `도구 → 개발자 API`: **`새 API 키 생성`** 후 복사
3. **튜터 워크스페이스 설정 (톱니바퀴):**
   - `채팅 설정`: 모델 `System default`(또는 `gemini-4-hydrogen`), 채팅 기록 `20`, 시스템 프롬프트에 `SYSTEM_PROMPT_TUTOR.md` 내용 붙여넣기
   - `에이전트 구성`: 에이전트 모델도 반드시 **`gemini-4-hydrogen`**으로 변경 후 **`Update workspace agent`** 클릭
   - `벡터 데이터베이스`: 정제한 논문 `.md` 파일 업로드 → 워크스페이스로 이동 → **`저장 및 임베딩`** 후 `Accuracy Optimized`, 최대 문맥 조각 `4`, 유사성 임계값 `중간(0.50)` 또는 `낮음(0.25)` 저장
4. **`.env` 파일 수정 (메모장):**
   ```env
   ANYTHINGLLM_URL=http://localhost:3001
   ANYTHINGLLM_API_KEY=발급받은_AnythingLLM_Developer_API_키
   ANYTHINGLLM_WORKSPACE_SLUG=튜터_워크스페이스_슬러그
   SIM_WORKSPACE_SLUG=
   DEFAULT_CHAT_MODE=chat
   PORT=8765
   ```
5. **`start.bat` 더블 클릭** → 브라우저에서 **`http://127.0.0.1:8765`** 접속
