# 검정고시 종합포털

[![GitHub Sponsors](https://img.shields.io/badge/Sponsor-javakorea-ea4aaa?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/javakorea)
[![운영 데모](https://img.shields.io/badge/운영_데모-검정고시_종합포털-0d3656)](https://teammoca.co.kr/system/homepage/portfolio/gosi-portal/index.jsp)

초·중·고졸 검정고시를 준비하는 사람이 응시 자격, 원서접수, 시험 일정, 성적 조회 안내를 한곳에서 찾을 수 있도록 만든 반응형 JSP 홈페이지입니다.

## 화면 구성

- **홈** — 시험 일정 카드, 퀵메뉴, 시험 준비 흐름, 최신 공지
- **안내 화면** — 검정고시 안내, 원서접수, 시험정보, 성적·합격, 증명서 발급, 자료실
- **공지사항** — 예시 공지 목록과 개별 공지 상세
- **모바일** — 접이식 메뉴와 화면 너비에 맞춰 재배치되는 카드

이 프로젝트는 포트폴리오 데모입니다. 공지사항은 예시이며, 실제 시험 일정과 접수 방법은 관할 교육청 공고를 확인하세요. 히어로 사진과 로고는 데모용 대체 자산입니다.

## 로컬에서 실행

JSP를 지원하는 Tomcat이 필요합니다. 외부 데이터베이스나 별도 빌드 과정 없이 실행할 수 있습니다.

1. Tomcat의 `webapps/` 아래에 `gosi-portal/` 폴더를 만듭니다.
2. 이 저장소의 `index.jsp`와 `assets/`를 그 폴더에 복사합니다.
3. Tomcat을 실행하고 [로컬 포털](http://localhost:8080/gosi-portal/index.jsp)을 엽니다.

## 파일 구조

| 경로 | 역할 |
| --- | --- |
| `index.jsp` | 홈, 안내 화면, 예시 공지 목록과 상세 |
| `assets/` | 스타일, 모바일 메뉴, 이미지, 아이콘 |
| `.github/FUNDING.yml` | GitHub Sponsor 버튼 설정 |

## 후원

프로젝트가 도움이 되었다면 [GitHub Sponsors에서 후원하기](https://github.com/sponsors/javakorea)를 이용해 주세요.
