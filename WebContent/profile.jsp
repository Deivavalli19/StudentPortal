<%@ page import="com.main.Student" %>
<%
    request.setAttribute("activePage", "profile");
    Student student = (Student) request.getAttribute("student");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Profile - Student Information Portal</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<%@ include file="sidebar.jsp" %>
            <h1>Student Profile</h1>
            <div class="panel" style="max-width:480px;">
                <% if (student != null) { %>
                    <div class="info-row"><span>Name</span><span><%= student.getStudentName() %></span></div>
                    <div class="info-row"><span>Phone</span><span><%= student.getPhone() %></span></div>
                    <div class="info-row"><span>Department</span><span><%= student.getDepartment() %></span></div>
                    <div class="info-row"><span>Year</span><span><%= student.getYear() %></span></div>
                    <div class="info-row"><span>Roll No</span><span><%= student.getRollNo() %></span></div>
                <% } else { %>
                    <p style="font-size:13px; color:#888;">Profile not found.</p>
                <% } %>
            </div>
            <p style="margin-top:12px;"><a href="api/profile" target="_blank" style="color:#2a5298; font-size:13px;">View this profile as JSON &rarr;</a></p>
        </main>
    </div>
</div>
</body>
</html>