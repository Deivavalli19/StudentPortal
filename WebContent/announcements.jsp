<%@ page import="com.main.Announcement, java.util.List" %>
<%
request.setAttribute("activePage", "announcements");
    List<Announcement> announcements = (List<Announcement>) request.getAttribute("announcements");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Announcements - Student Information Portal</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<%@ include file="sidebar.jsp" %>
            <h1>Announcements</h1>
            <div class="panel">
                <% for (Announcement a : announcements) { %>
                    <div class="announcement-item">
                        <div class="a-title"><%= a.getTitle() %></div>
                        <div class="a-date"><%= a.getAnnouncementDate() %></div>
                        <div class="a-desc"><%= a.getDescription() %></div>
                    </div>
                <% } %>
                <% if (announcements.isEmpty()) { %>
                    <p style="font-size:13px; color:#888;">No announcements yet.</p>
                <% } %>
            </div>
        </div>
    </div>
</div>
</body>
</html>