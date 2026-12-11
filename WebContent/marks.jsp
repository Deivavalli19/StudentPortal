<%@ page import="com.main.Marks, com.main.Announcement, java.util.List" %>
<%
    request.setAttribute("activePage", "marks");
    List<Marks> marksList = (List<Marks>) request.getAttribute("marksList");
    List<Announcement> announcements = (List<Announcement>) request.getAttribute("announcements");
    if (announcements == null) {
        announcements = java.util.Collections.emptyList();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Marks - Student Information Portal</title>
<link rel="stylesheet" href="style.css">
<style>
@media print {
    .sidebar, .topbar, .announcement-trigger-btn, .export-btn, .view-notice-badge, .announcement-overlay, .announcement-popup {
        display: none !important;
    }
    .app, .main-wrapper, .content {
        display: block !important;
        padding: 0 !important;
    }
    .panel { box-shadow: none !important; border: 1px solid #ccc !important; }
}
</style>
</head>
<body>
<%@ include file="sidebar.jsp" %>
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:16px; flex-wrap:wrap; gap:10px;">
                <h1>Your Academic Marks</h1>
                <div style="display:flex; gap:8px;">
                    <button type="button" class="announcement-trigger-btn" onclick="exportMarksToCSV()">
                        &#128190; Export CSV
                    </button>
                    <button type="button" class="announcement-trigger-btn" style="background:#1a7f37;" onclick="window.print()">
                        &#128424; Print Report
                    </button>
                    <button type="button" class="announcement-trigger-btn" style="background:#6a4fc4;" onclick="openAnnouncementPopup()">
                        &#128226; Notices (<%= announcements.size() %>)
                    </button>
                </div>
            </div>

            <div class="panel">
                <table id="marksTable">
                    <thead>
                        <tr>
                            <th>Course Code</th>
                            <th>Course Name</th>
                            <th>Internal (40)</th>
                            <th>External (60)</th>
                            <th>Total (100)</th>
                            <th>Grade</th>
                            <th>Grade Point</th>
                        </tr>
                    </thead>
                    <tbody>
                    <% 
                        double totalGradePoints = 0;
                        int subjectCount = 0;
                        if (marksList != null && !marksList.isEmpty()) { 
                            for (Marks m : marksList) {
                                int total = m.getTotal();
                                String grade;
                                int gp;
                                if (total >= 90) { grade = "O"; gp = 10; }
                                else if (total >= 80) { grade = "A+"; gp = 9; }
                                else if (total >= 70) { grade = "A"; gp = 8; }
                                else if (total >= 60) { grade = "B+"; gp = 7; }
                                else if (total >= 50) { grade = "B"; gp = 6; }
                                else { grade = "RA"; gp = 0; }
                                
                                totalGradePoints += gp;
                                subjectCount++;
                    %>
                        <tr class="marks-row" onclick="openAnnouncementPopup('Notices regarding <%= m.getCourseCode() %>')">
                            <td><strong><%= m.getCourseCode() %></strong></td>
                            <td><%= m.getCourseName() %></td>
                            <td><%= m.getInternalMark() %></td>
                            <td><%= m.getExternalMark() %></td>
                            <td><strong><%= m.getTotal() %></strong></td>
                            <td>
                                <span style="padding:2px 8px; border-radius:4px; font-weight:700; font-size:12px; background:<%= "RA".equals(grade) ? "#fde7e9" : "#eef2ff" %>; color:<%= "RA".equals(grade) ? "#d1242f" : "#2a5298" %>;">
                                    <%= grade %>
                                </span>
                            </td>
                            <td><strong><%= gp %> / 10</strong></td>
                        </tr>
                    <%      } 
                        } %>
                    </tbody>
                </table>

                <% if (subjectCount > 0) { 
                    double sgpa = totalGradePoints / subjectCount;
                %>
                    <div style="margin-top:20px; padding:14px 18px; background:#f8fafc; border:1px solid #e2e8f0; border-radius:8px; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:10px;">
                        <div>
                            <span style="font-size:13px; color:#64748b;">Semester Grade Point Average (SGPA):</span>
                            <strong style="font-size:18px; color:#1e3c72; margin-left:8px;"><%= String.format("%.2f", sgpa) %> / 10.00</strong>
                        </div>
                        <div>
                            <span style="font-size:12px; padding:4px 12px; border-radius:12px; font-weight:600; background:<%= sgpa >= 8.0 ? "#e6f6ea" : "#e0f2fe" %>; color:<%= sgpa >= 8.0 ? "#1a7f37" : "#0369a1" %>;">
                                <%= sgpa >= 8.0 ? "First Class with Distinction" : "First Class" %>
                            </span>
                        </div>
                    </div>
                <% } else { %>
                    <p style="font-size:13px; color:#888; margin-top:10px;">No marks recorded yet.</p>
                <% } %>
            </div>
        </main>
    </div>
</div>

<!-- Backdrop -->
<div id="announcementOverlay" class="announcement-overlay" onclick="closeAnnouncementPopup()"></div>

<!-- Slide-in Announcement Popup Drawer -->
<div id="announcementSidebarPopup" class="announcement-popup">
    <div class="popup-header">
        <div>
            <h2 style="font-size:18px; margin:0; color:#fff;">&#128226; Announcements</h2>
            <div id="popupContext" style="font-size:12px; color:#c6cede; margin-top:4px;">Institutional Announcements</div>
        </div>
        <button type="button" class="popup-close-btn" onclick="closeAnnouncementPopup()">&times;</button>
    </div>
    <div class="popup-body">
        <% for (Announcement a : announcements) { %>
            <div class="announcement-item" style="padding:12px 0;">
                <div class="a-title" style="color:#16233f; font-weight:600;"><%= a.getTitle() %></div>
                <div class="a-date" style="color:#888; font-size:11px;"><%= a.getAnnouncementDate() %></div>
                <div class="a-desc" style="color:#444; font-size:13px; margin-top:4px;"><%= a.getDescription() %></div>
            </div>
        <% } %>
        <% if (announcements.isEmpty()) { %>
            <p style="font-size:13px; color:#888; padding-top:16px;">No announcements available.</p>
        <% } %>
    </div>
</div>

<script>
function openAnnouncementPopup(contextMsg) {
    const ctx = document.getElementById('popupContext');
    ctx.textContent = contextMsg ? contextMsg : 'Institutional Announcements';
    document.getElementById('announcementOverlay').classList.add('active');
    document.getElementById('announcementSidebarPopup').classList.add('active');
}

function closeAnnouncementPopup() {
    document.getElementById('announcementOverlay').classList.remove('active');
    document.getElementById('announcementSidebarPopup').classList.remove('active');
}

function exportMarksToCSV() {
    let csv = [];
    csv.push(['Course Code', 'Course Name', 'Internal', 'External', 'Total', 'Grade', 'Grade Point'].join(','));
    
    const rows = document.querySelectorAll('#marksTable tbody tr');
    rows.forEach(row => {
        const cols = row.querySelectorAll('td');
        if (cols.length >= 7) {
            const data = [
                '"' + cols[0].innerText.trim() + '"',
                '"' + cols[1].innerText.trim() + '"',
                cols[2].innerText.trim(),
                cols[3].innerText.trim(),
                cols[4].innerText.trim(),
                '"' + cols[5].innerText.trim() + '"',
                '"' + cols[6].innerText.trim() + '"'
            ];
            csv.push(data.join(','));
        }
    });

    const blob = new Blob([csv.join('\n')], { type: 'text/csv' });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.setAttribute('href', url);
    a.setAttribute('download', 'Marks_Report.csv');
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
}
</script>
</body>
</html>