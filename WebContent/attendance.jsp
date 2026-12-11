<%@ page import="com.main.Attendance, java.util.List" %>
<%
    request.setAttribute("activePage", "attendance");
    List<Attendance> attendanceList = (List<Attendance>) request.getAttribute("attendanceList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Attendance - Student Information Portal</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<%@ include file="sidebar.jsp" %>
            <h1>Your Attendance Record</h1>
            <div class="panel">
                <table>
                    <thead>
                        <tr>
                            <th>Course Code</th>
                            <th>Course Name</th>
                            <th>Classes Held</th>
                            <th>Classes Attended</th>
                            <th>Percentage</th>
                        </tr>
                    </thead>
                    <tbody>
                    <% if (attendanceList != null) {
                        for (Attendance a : attendanceList) { 
                            boolean isLow = a.getPercentage() < 75.0;
                    %>
                        <tr style="<%= isLow ? "background-color: #fff1f2;" : "" %>">
                            <td><strong><%= a.getCourseCode() %></strong></td>
                            <td><%= a.getCourseName() %></td>
                            <td><%= a.getClassesHeld() %></td>
                            <td><%= a.getClassesAttended() %></td>
                            <td>
                                <strong style="color: <%= isLow ? "#d1242f" : "#1a7f37" %>;">
                                    <%= String.format("%.0f", a.getPercentage()) %>%
                                </strong>
                                <% if (isLow) { %>
                                    <span style="font-size:11px; color:#d1242f; margin-left:6px; font-weight:600;">(Shortage)</span>
                                <% } %>
                            </td>
                        </tr>
                    <%  } 
                       } %>
                    </tbody>
                </table>
                <% if (attendanceList == null || attendanceList.isEmpty()) { %>
                    <p style="font-size:13px; color:#888; margin-top:10px;">No attendance recorded yet.</p>
                <% } %>
            </div>
        </main>
    </div>
</div>
</body>
</html>