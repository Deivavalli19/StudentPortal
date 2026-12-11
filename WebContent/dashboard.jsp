<%@ page import="com.main.Student, com.main.Announcement, java.util.List" %>
<%
    request.setAttribute("activePage", "dashboard");
    Student student = (Student) request.getAttribute("student");
    double avgMarks = (Double) request.getAttribute("avgMarks");
    double avgAttendance = (Double) request.getAttribute("avgAttendance");
    List<Announcement> announcements = (List<Announcement>) request.getAttribute("announcements");

    // NEW LOGIC: Exam Eligibility & Academic Standing
    boolean isEligibleForExam = avgAttendance >= 75.0;
    String gradeClass;
    if (avgMarks >= 85) gradeClass = "First Class with Distinction";
    else if (avgMarks >= 60) gradeClass = "First Class";
    else if (avgMarks >= 40) gradeClass = "Pass Division";
    else gradeClass = "Needs Improvement";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Dashboard - Student Information Portal</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<%@ include file="sidebar.jsp" %>
            <h1>Welcome, <%= student != null ? student.getStudentName() : "" %></h1>

            <div class="stat-cards">
                <div class="stat-card blue">
                    <div class="label">Overall Attendance</div>
                    <div class="value"><%= String.format("%.0f", avgAttendance) %>%</div>
                    <div style="margin-top:10px;">
                        <span style="font-size:12px; padding:4px 10px; border-radius:12px; background:<%= isEligibleForExam ? "rgba(255,255,255,0.25)" : "#d1242f" %>; font-weight:600;">
                            <%= isEligibleForExam ? "&#10004; Exam Eligible (&#8805; 75%)" : "&#9888; Attendance Shortage (< 75%)" %>
                        </span>
                    </div>
                </div>

                <div class="stat-card green">
                    <div class="label">Average Marks</div>
                    <div class="value"><%= String.format("%.0f", avgMarks) %>%</div>
                    <div style="margin-top:10px;">
                        <span style="font-size:12px; padding:4px 10px; border-radius:12px; background:rgba(255,255,255,0.25); font-weight:600;">
                            <%= gradeClass %>
                        </span>
                    </div>
                </div>
            </div>

            <div class="panel">
                <h2>Recent Announcements</h2>
                <% if (announcements != null) {
                    for (Announcement a : announcements) { %>
                    <div class="announcement-item">
                        <div class="a-title"><%= a.getTitle() %></div>
                        <div class="a-date"><%= a.getAnnouncementDate() %></div>
                        <div class="a-desc"><%= a.getDescription() %></div>
                    </div>
                <%   }
                   } %>
                <% if (announcements == null || announcements.isEmpty()) { %>
                    <p style="font-size:13px; color:#888;">No announcements yet.</p>
                <% } %>
            </div>
        </main>
    </div>
</div>
</body>
</html>