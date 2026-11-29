<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" trimDirectiveWhitespaces="true" %>
<%
    String[][] notices = {
        {"검정고시 응시자격 및 준비 서류 안내", "응시 자격과 제출 서류는 관할 교육청의 해당 회차 시행 공고에서 확인하세요."},
        {"온라인 원서접수 전 확인 사항", "원서접수 기간과 접수 방법을 확인한 뒤 관할 교육청이 안내한 접수 페이지를 이용하세요."},
        {"시험장과 수험생 유의사항 확인", "수험표와 관할 교육청 공고에서 시험 장소, 입실 시간과 준비물을 확인하세요."},
        {"합격자 발표 및 성적조회 안내", "합격자 발표일과 성적 조회 방법은 관할 교육청 공지에서 확인하세요."}
    };
    String[][] steps = {
        {"wpforms", "준비하기", "응시 자격과 준비 서류를 확인하세요."},
        {"pencil", "신청하기", "교육청 공고에서 접수 기간과 방법을 확인하세요."},
        {"book", "시험보기", "시험장, 시간표와 수험생 유의사항을 확인하세요."},
        {"trophy", "결과확인", "관할 교육청 공고에서 합격과 성적 조회 방법을 확인하세요."}
    };
    String[][] quick = {
        {"graduation-cap", "검정고시란?", "guide"}, {"wpforms", "응시자격 안내", "guide"},
        {"desktop", "원서접수", "apply"}, {"bar-chart", "성적조회", "results"},
        {"certificate", "합격자 확인", "results"}, {"file-text-o", "증명서 발급", "certificates"}
    };
    String[][] sections = {
        {"guide", "검정고시 안내", "검정고시는 초등학교·중학교·고등학교 졸업과 동등한 학력을 인정받을 수 있는 시험입니다.", "응시할 시험의 자격 요건과 제출 서류는 관할 교육청의 시행 공고에서 확인하세요."},
        {"apply", "원서접수", "관할 교육청의 시행 공고에서 접수 기간, 접수 방법, 제출 서류를 확인하세요."},
        {"exams", "시험정보", "시험일, 시험장, 과목별 시간표와 준비물은 관할 교육청의 시행 공고와 수험표에서 확인하세요."},
        {"results", "성적·합격", "관할 교육청이 안내하는 합격자 발표일과 성적 조회 방법을 확인하세요."},
        {"certificates", "증명서 발급", "검정고시 합격증명서와 성적증명서의 신청 방법은 정부24 또는 관할 교육청의 안내에서 확인하세요."},
        {"resources", "자료실", "시험 준비에 필요한 기출문제와 정답은 한국교육과정평가원 또는 관할 교육청 자료실에서 확인하세요."},
        {"notices", "공지사항"}
    };
    String[] schedule = {"원서접수", "시험일", "합격자 발표", "성적조회 및 증명서"};
    String requestedSection = request.getParameter("section");
    String[] activeSection = null;
    for (String[] section : sections) {
        if (section[0].equals(requestedSection)) {
            activeSection = section;
            break;
        }
    }
    String requestedNotice = request.getParameter("notice");
    int selected = -1;
    for (int i = 0; i < notices.length; i++) {
        if (Integer.toString(i + 1).equals(requestedNotice)) selected = i;
    }
    if (requestedNotice != null && selected < 0) response.setStatus(404);
    if (requestedSection != null && activeSection == null && requestedNotice == null) response.setStatus(404);
    String pageTitle = selected >= 0 ? notices[selected][0] : activeSection != null ? activeSection[1] : "";
%>
<!doctype html>
<html lang="ko">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><%= pageTitle.isEmpty() ? "" : pageTitle + " | " %>검정고시 종합포털 데모</title>
    <link rel="stylesheet" href="assets/icons.css">
    <link rel="stylesheet" href="assets/portal.css">
    <script src="assets/portal.js" defer></script>
</head>
<body>
<div class="gp" id="gp-top">
    <a class="gp-skip" href="#container">본문 바로가기</a>
    <p class="gp-demo-label">포트폴리오 데모 · 공지사항은 예시입니다.</p>
    <header class="gp-header">
        <div class="gp-wrap gp-header-inner">
            <a class="gp-brand" href="index.jsp">
                <img src="assets/mark.svg" alt="" width="42" height="42">
                <span><strong>검정고시 종합포털</strong><small>새로운 배움의 길을 여는 안내 서비스</small></span>
            </a>
            <button class="gp-menu-toggle" type="button" aria-expanded="false" aria-controls="gp-nav" hidden>메뉴</button>
            <nav id="gp-nav" class="gp-nav" aria-label="주 메뉴">
                <% for (String[] section : sections) {
                    boolean current = requestedNotice == null ? section == activeSection : "notices".equals(section[0]);
                %>
                <a href="?section=<%= section[0] %>"<%= current ? " aria-current=\"page\"" : "" %>><%= section[1] %></a>
                <% } %>
            </nav>
        </div>
    </header>
    <% if (requestedNotice == null && requestedSection == null) { %>
    <main id="container" tabindex="-1" class="gp-home">
        <section class="gp-hero" aria-labelledby="gp-title">
            <div class="gp-hero-art" aria-hidden="true"></div>
            <div class="gp-wrap gp-hero-inner">
                <div class="gp-intro">
                    <p class="gp-kicker">학력, 다시 시작할 수 있습니다</p>
                    <h1 id="gp-title">더 넓은 배움의 기회<br><em>검정고시</em></h1>
                    <p class="gp-intro-copy">초·중·고졸 학력인정 검정고시의<br>응시자격, 시험일정, 원서접수, 증명서 발급을<br>한곳에서 확인하세요.</p>
                    <div class="gp-hero-links">
                        <a class="gp-button gp-button-primary" href="?section=apply">원서접수 안내 <span aria-hidden="true">→</span></a>
                        <a class="gp-button gp-button-outline" href="?section=guide">검정고시 처음이신가요? <span aria-hidden="true">›</span></a>
                    </div>
                </div>
                <aside class="gp-schedule" id="schedule" aria-labelledby="gp-schedule-title">
                    <h2 id="gp-schedule-title"><i class="fa fa-calendar" aria-hidden="true"></i> 검정고시 주요 일정</h2>
                    <dl>
                        <% for (String label : schedule) { %>
                        <div><dt><%= label %></dt><dd>공고 확인</dd></div>
                        <% } %>
                    </dl>
                    <a href="?section=notices">공지사항 보기 <span aria-hidden="true">→</span></a>
                </aside>
            </div>
        </section>
        <div class="gp-lower">
            <div class="gp-wrap">
                <nav class="gp-quick" aria-label="퀵메뉴">
                    <% for (String[] item : quick) { %>
                    <a href="?section=<%= item[2] %>"><i class="fa fa-<%= item[0] %>" aria-hidden="true"></i> <span><%= item[1] %></span></a>
                    <% } %>
                </nav>
                <div class="gp-panels">
                    <section class="gp-guide" id="guide" aria-labelledby="gp-guide-title">
                        <div class="gp-guide-intro">
                            <h2 id="gp-guide-title">검정고시,<br>이렇게 준비하세요</h2>
                            <p>준비부터 합격 확인까지<br>단계별로 필요한 정보를 확인하세요.</p>
                            <a class="gp-round" href="?section=guide" aria-label="검정고시 준비 안내">→</a>
                        </div>
                        <ol class="gp-steps">
                            <% for (int i = 0; i < steps.length; i++) { %>
                            <li id="guide-step-<%= i + 1 %>">
                                <span class="gp-step-number">0<%= i + 1 %></span>
                                <i class="fa fa-<%= steps[i][0] %>" aria-hidden="true"></i>
                                <h3><%= steps[i][1] %></h3>
                                <p><%= steps[i][2] %></p>
                            </li>
                            <% } %>
                        </ol>
                    </section>
                    <section class="gp-notices" id="notices" aria-labelledby="gp-notice-title">
                        <div class="gp-notice-heading"><h2 id="gp-notice-title">공지사항</h2></div>
                        <ul class="gp-notice-list">
                            <% for (int i = 0; i < notices.length; i++) { %>
                            <li>
                                <span class="gp-notice-tag">예시</span>
                                <a href="?notice=<%= i + 1 %>"><%= notices[i][0] %></a>
                            </li>
                            <% } %>
                        </ul>
                    </section>
                </div>
            </div>
        </div>
    </main>
    <% } else if (requestedNotice != null) { %>
    <main id="container" tabindex="-1" class="gp-inner gp-wrap gp-notice-detail">
        <% if (selected >= 0) { %>
        <h1><%= notices[selected][0] %></h1>
        <p><%= notices[selected][1] %></p>
        <% } else { %>
        <h1>공지사항을 찾을 수 없습니다</h1>
        <% } %>
        <a class="gp-button gp-button-outline" href="?section=notices">← 공지사항 목록</a>
    </main>
    <% } else { %>
    <main id="container" tabindex="-1" class="gp-inner gp-wrap gp-notice-detail">
        <% if (activeSection == null) { %>
        <h1>페이지를 찾을 수 없습니다</h1>
        <% } else { %>
        <h1><%= activeSection[1] %></h1>
        <% if ("notices".equals(activeSection[0])) { %>
        <ul class="gp-notice-list">
            <% for (int i = 0; i < notices.length; i++) { %>
            <li><span class="gp-notice-tag">예시</span> <a href="?notice=<%= i + 1 %>"><%= notices[i][0] %></a></li>
            <% } %>
        </ul>
        <% } else { %>
        <% for (int i = 2; i < activeSection.length; i++) { %>
        <p><%= activeSection[i] %></p>
        <% } %>
        <% } %>
        <% } %>
        <p><a class="gp-button gp-button-outline" href="index.jsp">← 포털 홈</a></p>
    </main>
    <% } %>
    <footer class="gp-footer">
        <div class="gp-wrap">
            <strong>검정고시 종합포털</strong>
            <a href="https://teammoca.co.kr/system/homepage/portfolio.html">팀모카 포트폴리오</a>
            <a href="#gp-top">맨 위로 ↑</a>
        </div>
    </footer>
</div>
</body>
</html>
