<%@ page import="com.main.User" %>
<%
    User sessionUser = (User) session.getAttribute("user");
    String activePage = (String) request.getAttribute("activePage");
    if (activePage == null) activePage = "";
    String ctx = request.getContextPath();
%>
<div class="app">
    <aside class="sidebar">
        <div class="brand">&#127891; Student Portal</div>
        <nav>
            <a href="<%= ctx %>/dashboard" class="<%= "dashboard".equals(activePage) ? "active" : "" %>">Dashboard</a>
            <a href="<%= ctx %>/profile" class="<%= "profile".equals(activePage) ? "active" : "" %>">Profile</a>
            <a href="<%= ctx %>/marks" class="<%= "marks".equals(activePage) ? "active" : "" %>">Marks</a>
            <a href="<%= ctx %>/attendance" class="<%= "attendance".equals(activePage) ? "active" : "" %>">Attendance</a>
            <a href="<%= ctx %>/announcements" class="<%= "announcements".equals(activePage) ? "active" : "" %>">Announcements</a>
            <a href="placement" class="<%= "placement".equals(activePage) ? "active" : "" %>">Placement</a>
            <% if (sessionUser != null && "ADMIN".equalsIgnoreCase(sessionUser.getRole())) { %>
                <a href="<%= ctx %>/admin" class="<%= "admin".equals(activePage) ? "active" : "" %>">Admin</a>
            <% } %>
        </nav>
    </aside>
    <div class="main-wrapper">
        <header class="topbar">
            <span>Welcome, <strong><%= sessionUser != null ? sessionUser.getUsername() : "" %></strong></span>
            <a class="logout-btn" href="<%= ctx %>/logout">Logout</a>
        </header>
        <main class="content">