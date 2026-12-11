<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Set" %>
<%!
static String h(String s) {
    if (s == null) return "";
    return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;");
}
static String[] items(String s) {
    return (s == null || s.isEmpty()) ? new String[0] : s.split("\\|");
}
%>
<%
request.setAttribute("activePage", "placement");
List<com.main.Company> companies = (List<com.main.Company>) request.getAttribute("companies");
Set<Integer> applied = (Set<Integer>) request.getAttribute("applied");
String msg = request.getParameter("msg");
String msgType = "ok".equals(request.getParameter("type")) ? "success" : "error";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Placement - Student Information Portal</title>
<link rel="stylesheet" href="style.css">
<link rel="stylesheet" href="placement.css">
</head>
<body>
<%@ include file="sidebar.jsp" %>
<h1>Placement Drive</h1>
<% if (msg != null) { %><div class="msg <%= msgType %>"><%= h(msg) %></div><% } %>

<div class="pl-hero">
  <h2>Campus Recruitment 2026-27</h2>
  <p><%= companies.size() %> companies &bull; Tap a company to view details and apply</p>
</div>

<div class="pl-grid">
<% int i = 0; for (com.main.Company c : companies) { %>
  <div class="pl-tile" style="--c:<%= h(c.logoColor) %>; animation-delay:<%= i * 80 %>ms" onclick="openCo(<%= c.id %>)">
    <div class="pl-logo">
      <% if (c.logoFile != null && !c.logoFile.isEmpty()) { %>
        <img src="img/companies/<%= h(c.logoFile) %>" alt="<%= h(c.name) %>">
      <% } else { %><%= h(c.initials()) %><% } %>
    </div>
    <h3><%= h(c.name) %></h3>
    <p><%= h(c.industry) %></p>
    <span class="pl-badge"><%= c.positions.size() %> role<%= c.positions.size() == 1 ? "" : "s" %></span>
    <small><%= h(c.packageRange) %></small>
  </div>
<% i++; } %>
</div>

<% for (com.main.Company c : companies) { %>
<div class="pl-modal" id="co<%= c.id %>" onclick="if(event.target===this)closeCo()">
  <div class="pl-box" style="--c:<%= h(c.logoColor) %>">
    <div class="pl-head">
      <div class="pl-logo sm">
        <% if (c.logoFile != null && !c.logoFile.isEmpty()) { %>
          <img src="img/companies/<%= h(c.logoFile) %>" alt="">
        <% } else { %><%= h(c.initials()) %><% } %>
      </div>
      <div>
        <h2><%= h(c.name) %></h2>
        <p><%= h(c.industry) %> &bull; <%= h(c.location) %> &bull; <a href="<%= h(c.website) %>" target="_blank" rel="noopener">Website</a></p>
      </div>
      <button type="button" class="pl-close" onclick="closeCo()">&times;</button>
    </div>

    <div class="pl-body">
      <div class="pl-sec"><h4>About</h4><p><%= h(c.about) %></p></div>

      <div class="pl-sec"><h4>Eligibility</h4>
        <ul><% for (String t : items(c.eligibility)) { %><li><%= h(t) %></li><% } %></ul>
      </div>

      <div class="pl-sec"><h4>Selection Criteria</h4>
        <ul><% for (String t : items(c.criteria)) { %><li><%= h(t) %></li><% } %></ul>
      </div>

      <div class="pl-sec"><h4>Hiring Process</h4>
        <div class="pl-steps"><% for (String t : items(c.process)) { %><span><%= h(t) %></span><% } %></div>
      </div>

      <div class="pl-sec"><h4>Open Positions</h4>
        <% for (com.main.Position p : c.positions) { %>
        <div class="pl-pos">
          <div class="pl-pos-top"><b><%= h(p.title) %></b><span><%= h(p.ctc) %></span></div>
          <p><%= h(p.description) %></p>
          <ul><% for (String t : items(p.requirements)) { %><li><%= h(t) %></li><% } %></ul>
          <small>Openings: <%= p.openings %> &bull; Min CGPA: <%= p.minCgpa %> &bull; Max backlogs: <%= p.maxBacklogs %></small>
        </div>
        <% } %>
      </div>

      <div class="pl-sec"><h4>Apply Now <small>(last date: <%= c.lastDate %>)</small></h4>
        <% boolean any = false;
           for (com.main.Position p : c.positions) { if (!applied.contains(p.id)) { any = true; } } %>
        <% if (!any) { %>
          <p class="pl-done">&#10003; You have applied to all positions at <%= h(c.name) %>.</p>
        <% } else { %>
        <form method="post" action="placement/apply" enctype="multipart/form-data" class="pl-form">
          <label>Position</label>
          <select name="positionId" required>
            <% for (com.main.Position p : c.positions) { %>
              <option value="<%= p.id %>" <%= applied.contains(p.id) ? "disabled" : "" %>><%= h(p.title) %><%= applied.contains(p.id) ? " (applied)" : "" %></option>
            <% } %>
          </select>
          <div class="pl-row">
            <div><label>CGPA</label><input type="number" name="cgpa" step="0.1" min="0" max="10" required></div>
            <div><label>Active backlogs</label><input type="number" name="backlogs" min="0" value="0" required></div>
          </div>
          <label>Key skills</label>
          <input type="text" name="skills" maxlength="250" placeholder="Java, SQL, Python..." required>
          <label>Why should we hire you?</label>
          <textarea name="note" rows="3" maxlength="800" required></textarea>
          <label>Resume / CV (PDF, max 2 MB)</label>
          <input type="file" name="cv" accept="application/pdf" required>
          <label>Profile photo (JPG/PNG, optional)</label>
          <input type="file" name="photo" accept="image/png,image/jpeg">
          <button type="submit" class="pl-apply">Submit Application</button>
        </form>
        <% } %>
      </div>
    </div>
  </div>
</div>
<% } %>

        </div>
    </div>
</div>
<script>
function openCo(id){ document.getElementById('co'+id).classList.add('open'); document.body.style.overflow='hidden'; }
function closeCo(){ document.querySelectorAll('.pl-modal.open').forEach(function(m){ m.classList.remove('open'); }); document.body.style.overflow=''; }
document.addEventListener('keydown', function(e){ if(e.key==='Escape') closeCo(); });
</script>
</body>
</html>