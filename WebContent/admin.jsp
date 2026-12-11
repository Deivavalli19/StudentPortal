<%@ page import="com.main.Student, com.main.Course, java.util.List" %>
<%
    request.setAttribute("activePage", "admin");
    int totalStudents = (Integer) request.getAttribute("totalStudents");
    int totalAnnouncements = (Integer) request.getAttribute("totalAnnouncements");
    List<Student> students = (List<Student>) request.getAttribute("students");
    List<Course> courses = (List<Course>) request.getAttribute("courses");
    String added = request.getParameter("added");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin - Student Information Portal</title>
<link rel="stylesheet" href="style.css">
<style>
.clickable-member {
    cursor: pointer;
    transition: all 0.15s ease;
}
.clickable-member:hover {
    background: #edf2f9 !important;
    transform: translateX(4px);
}
.modal-overlay {
    position: fixed;
    top: 0; left: 0; width: 100vw; height: 100vh;
    background: rgba(0, 0, 0, 0.5);
    z-index: 1000;
    display: none;
    align-items: center;
    justify-content: center;
    padding: 20px;
}
.modal-overlay.active { display: flex; }
.modal-box {
    background: #fff;
    width: 100%;
    max-width: 720px;
    max-height: 90vh;
    border-radius: 12px;
    box-shadow: 0 12px 36px rgba(0,0,0,0.25);
    display: flex;
    flex-direction: column;
    overflow: hidden;
    animation: popIn 0.2s ease-out;
}
@keyframes popIn {
    from { opacity: 0; transform: scale(0.95); }
    to { opacity: 1; transform: scale(1); }
}
.modal-head {
    background: #16233f;
    color: #fff;
    padding: 18px 24px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}
.modal-head h3 { font-size: 18px; margin: 0; }
.modal-close {
    background: none; border: none; color: #fff; font-size: 24px; cursor: pointer;
}
.modal-body {
    padding: 24px;
    overflow-y: auto;
    flex: 1;
}
.modal-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 12px;
    background: #f8fafc;
    border: 1px solid #e2e8f0;
    padding: 14px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-size: 13px;
}
.modal-grid div span { color: #64748b; font-weight: 500; display: block; font-size: 11px; text-transform: uppercase; }
.modal-grid div strong { color: #1e293b; font-size: 14px; }
.modal-section-title {
    font-size: 15px;
    color: #16233f;
    margin: 16px 0 10px;
    font-weight: 600;
}
</style>
</head>
<body>
<%@ include file="sidebar.jsp" %>

    <div class="admin-banner">
        <div class="icon">&#128188;</div>
        <div>
            <h1>Admin Dashboard</h1>
            <p>Click any student row to inspect their attendance and marks.</p>
        </div>
    </div>

    <% String error = request.getParameter("error");
       if (error != null) { %>
        <div class="msg error"><%= error.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;") %></div>
    <% } %>
    <% if ("marks".equals(added)) { %>
        <div class="msg success">Marks added successfully.</div>
    <% } else if ("attendance".equals(added)) { %>
        <div class="msg success">Attendance added successfully.</div>
    <% } else if ("announcement".equals(added)) { %>
        <div class="msg success">Announcement published successfully.</div>
    <% } %>

    <div class="stat-cards">
        <div class="stat-card blue">
            <div class="label">Total Students</div>
            <div class="value"><%= totalStudents %></div>
        </div>
        <div class="stat-card green">
            <div class="label">Total Announcements</div>
            <div class="value"><%= totalAnnouncements %></div>
        </div>
    </div>

    <!-- Student Roster -->
    <div class="panel" style="margin-bottom:24px;">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:12px; flex-wrap:wrap; gap:8px;">
            <h2>All Students</h2>
            <span style="font-size:12px; color:#64748b;">(Click any row to view complete academic profile)</span>
        </div>
        <div style="display:flex; gap:12px; margin-bottom:14px; flex-wrap:wrap;">
            <div class="field" style="flex:2; min-width:220px; margin-bottom:0;">
                <input type="text" id="search" placeholder="Search by name, department, roll no...">
            </div>
            <div class="field" style="flex:1; min-width:180px; margin-bottom:0;">
                <select id="programFilter">
                    <option value="">All Programs</option>
                    <option value="MCA">MCA</option>
                    <option value="MSCCS">MSc Computer Science</option>
                    <option value="BSCCS">BSc Computer Science</option>
                    <option value="CYBR">MSc Cybersecurity</option>
                    <option value="DSCI">MSc Data Science</option>
                </select>
            </div>
        </div>

        <div id="memberList">
        <% 
           String[] colors = {"#2a5298","#1a7f37","#c2410c","#7c3aed","#0891b2"};
           int idx = 0;
           if (students != null) {
               for (Student s : students) {
                   String initial = (s.getStudentName() != null && !s.getStudentName().isEmpty())
                           ? s.getStudentName().substring(0,1).toUpperCase() : "?";
                   String color = colors[idx % colors.length];
                   idx++;
        %>
            <div class="member-row clickable-member" 
                 onclick="viewStudentDetail(<%= s.getStudentId() %>)"
                 data-search="<%= (s.getStudentName() + " " + s.getDepartment() + " " + s.getRollNo()).toLowerCase() %>" 
                 data-program="<%= s.getDepartment() %>">
                <div class="avatar" style="background:<%= color %>;"><%= initial %></div>
                <div class="member-info" style="flex:1;">
                    <div class="m-name"><%= s.getStudentName() %></div>
                    <div class="m-sub"><%= s.getDepartment() %> &middot; Year <%= s.getYear() %> &middot; Roll No: <%= s.getRollNo() %> &middot; Student ID: <%= s.getStudentId() %></div>
                </div>
                <div style="font-size:12px; color:#2a5298; font-weight:600; padding-right:12px;">View Report &rarr;</div>
            </div>
        <%     }
           } %>
        </div>
        <p id="noMatches" style="display:none; font-size:13px; color:#888; margin-top:10px;">No matching students found.</p>
    </div>

    <!-- Add Marks and Add Attendance Section -->
    <div class="stat-cards" style="align-items:flex-start;">
        <div class="panel" style="flex:1; min-width:280px;">
            <h2>Add Marks</h2>
            <form action="addMarks" method="post">
                <div class="field">
                    <label>Student</label>
                    <select name="studentId" class="student-select" required>
                        <% if (students != null) {
                            for (Student s : students) { %>
                                <option value="<%= s.getStudentId() %>" data-program="<%= s.getDepartment() %>" data-year="<%= s.getYear() %>">
                                    <%= s.getStudentName() %> (<%= s.getRollNo() %>) - <%= s.getDepartment() %>
                                </option>
                        <%  }
                        } %>
                    </select>
                </div>
                <div class="field">
                    <label>Course</label>
                    <select name="courseId" class="course-select" required>
                        <% if (courses != null) {
                            for (Course c : courses) { %>
                                <option value="<%= c.getCourseId() %>" data-program="<%= c.getProgram() %>" data-year="<%= c.getYear() %>">
                                    <%= c.getCourseCode() %> - <%= c.getCourseName() %>
                                </option>
                        <%  }
                        } %>
                    </select>
                </div>
                <div class="field">
                    <label>Internal Mark (max 40)</label>
                    <input type="number" name="internalMark" min="0" max="40" required>
                </div>
                <div class="field">
                    <label>External Mark (max 60)</label>
                    <input type="number" name="externalMark" min="0" max="60" required>
                </div>
                <button type="submit" class="primary">Add Marks</button>
            </form>
        </div>

        <div class="panel" style="flex:1; min-width:280px;">
            <h2>Add Attendance</h2>
            <form action="addAttendance" method="post">
                <div class="field">
                    <label>Student</label>
                    <select name="studentId" class="student-select" required>
                        <% if (students != null) {
                            for (Student s : students) { %>
                                <option value="<%= s.getStudentId() %>" data-program="<%= s.getDepartment() %>" data-year="<%= s.getYear() %>">
                                    <%= s.getStudentName() %> (<%= s.getRollNo() %>) - <%= s.getDepartment() %>
                                </option>
                        <%  }
                        } %>
                    </select>
                </div>
                <div class="field">
                    <label>Course</label>
                    <select name="courseId" class="course-select" required>
                        <% if (courses != null) {
                            for (Course c : courses) { %>
                                <option value="<%= c.getCourseId() %>" data-program="<%= c.getProgram() %>" data-year="<%= c.getYear() %>">
                                    <%= c.getCourseCode() %> - <%= c.getCourseName() %>
                                </option>
                        <%  }
                        } %>
                    </select>
                </div>
                <div class="field">
                    <label>Classes Held</label>
                    <input type="number" name="classesHeld" min="0" required>
                </div>
                <div class="field">
                    <label>Classes Attended</label>
                    <input type="number" name="classesAttended" min="0" required>
                </div>
                <button type="submit" class="primary">Add Attendance</button>
            </form>
        </div>
    </div>

    <!-- Announcement Panel -->
    <div class="panel" style="margin-top: 24px;">
        <h2>Publish Institutional Announcement</h2>
        <form action="addAnnouncement" method="post" style="display:flex; flex-direction:column; gap:12px;">
            <div class="field" style="margin-bottom:0;">
                <label for="annTitle">Title</label>
                <input type="text" id="annTitle" name="title" placeholder="e.g. Mid-term Exam Schedule" required>
            </div>
            <div class="field" style="margin-bottom:0;">
                <label for="annDesc">Description</label>
                <textarea id="annDesc" name="description" rows="3" style="width:100%; padding:10px 12px; border:1px solid #ccc; border-radius:6px; font-size:14px;" placeholder="Notice details..." required></textarea>
            </div>
            <div>
                <button type="submit" class="primary" style="width:auto; padding:10px 24px;">Publish Announcement</button>
            </div>
        </form>
    </div>

        </main>
    </div>
</div>

<!-- Student Detail Pop-up Modal -->
<div id="studentDetailModal" class="modal-overlay" onclick="closeStudentDetail(event)">
    <div class="modal-box" onclick="event.stopPropagation()">
        <div class="modal-head">
            <h3 id="modalStudentName">Student Academic Profile</h3>
            <button class="modal-close" onclick="closeStudentDetail()">&times;</button>
        </div>
        <div class="modal-body">
            <!-- Profile Info Grid -->
            <div class="modal-grid" id="modalStudentInfo"></div>

            <!-- Attendance Table -->
            <div class="modal-section-title">&#128197; Attendance Records</div>
            <div id="modalAttendanceArea"></div>

            <!-- Marks Table -->
            <div class="modal-section-title" style="margin-top:22px;">&#127891; Marks Records</div>
            <div id="modalMarksArea"></div>
        </div>
    </div>
</div>

<script>
// Filter search
function applyFilters() {
    const q = document.getElementById('search').value.trim().toLowerCase();
    const program = document.getElementById('programFilter').value;
    const rows = document.querySelectorAll('.member-row');
    let visibleCount = 0;

    rows.forEach(row => {
        const matchesSearch = row.dataset.search.includes(q);
        const matchesProgram = !program || row.dataset.program === program;
        if (matchesSearch && matchesProgram) {
            row.style.display = 'flex';
            visibleCount++;
        } else {
            row.style.display = 'none';
        }
    });

    const noMatches = document.getElementById('noMatches');
    if (noMatches) {
        noMatches.style.display = (visibleCount === 0 && rows.length > 0) ? 'block' : 'none';
    }
}
document.getElementById('search').addEventListener('input', applyFilters);
document.getElementById('programFilter').addEventListener('change', applyFilters);

// Dynamically filter course dropdown by student
document.querySelectorAll('.student-select').forEach(function (studentSelect) {
    const form = studentSelect.closest('form');
    const courseSelect = form.querySelector('.course-select');

    function filterCourses() {
        const opt = studentSelect.options[studentSelect.selectedIndex];
        if (!opt) return;
        const program = opt.dataset.program;
        const studentYear = opt.dataset.year;
        let firstVisible = null;

        Array.from(courseSelect.options).forEach(o => {
            const match = o.dataset.program === program && (o.dataset.year === "0" || o.dataset.year === studentYear);
            o.hidden = !match;
            if (match && !firstVisible) firstVisible = o;
        });
        if (firstVisible) courseSelect.value = firstVisible.value;
    }
    studentSelect.addEventListener('change', filterCourses);
    filterCourses();
});

// Fetch and display full student details in the popup modal
function viewStudentDetail(studentId) {
    fetch('api/student-detail?studentId=' + studentId)
        .then(res => {
            if (!res.ok) throw new Error('Failed to load student details');
            return res.json();
        })
        .then(data => {
            const s = data.student;
            document.getElementById('modalStudentName').textContent = s.studentName + ' - Academic Details';
            
            // Render profile header
            document.getElementById('modalStudentInfo').innerHTML = 
                '<div><span>Roll Number</span><strong>' + (s.rollNo || '-') + '</strong></div>' +
                '<div><span>Department</span><strong>' + (s.department || '-') + '</strong></div>' +
                '<div><span>Year</span><strong>Year ' + s.year + '</strong></div>' +
                '<div><span>Contact Phone</span><strong>' + (s.phone || '-') + '</strong></div>';

            // Render attendance table
            let attHtml = '<table><thead><tr><th>Course</th><th>Classes Held</th><th>Attended</th><th>Percentage</th></tr></thead><tbody>';
            if (data.attendance.length === 0) {
                attHtml += '<tr><td colspan="4" style="color:#888; text-align:center;">No attendance recorded yet.</td></tr>';
            } else {
                data.attendance.forEach(a => {
                    const isLow = a.pct < 75;
                    attHtml += '<tr><td><strong>' + a.code + '</strong> - ' + a.name + '</td>' +
                               '<td>' + a.held + '</td><td>' + a.attended + '</td>' +
                               '<td><strong style="color:' + (isLow ? '#d1242f' : '#1a7f37') + '">' + a.pct.toFixed(0) + '%</strong>' +
                               (isLow ? ' <span style="font-size:11px; color:#d1242f; font-weight:600;">(Shortage)</span>' : '') +
                               '</td></tr>';
                });
            }
            attHtml += '</tbody></table>';
            document.getElementById('modalAttendanceArea').innerHTML = attHtml;

            // Render marks table
            let marksHtml = '<table><thead><tr><th>Course</th><th>Internal (40)</th><th>External (60)</th><th>Total (100)</th></tr></thead><tbody>';
            if (data.marks.length === 0) {
                marksHtml += '<tr><td colspan="4" style="color:#888; text-align:center;">No marks recorded yet.</td></tr>';
            } else {
                data.marks.forEach(m => {
                    marksHtml += '<tr><td><strong>' + m.code + '</strong> - ' + m.name + '</td>' +
                                 '<td>' + m.internal + '</td><td>' + m.external + '</td>' +
                                 '<td><strong>' + m.total + '</strong></td></tr>';
                });
            }
            marksHtml += '</tbody></table>';
            document.getElementById('modalMarksArea').innerHTML = marksHtml;

            // Open modal
            document.getElementById('studentDetailModal').classList.add('active');
        })
        .catch(err => {
            alert('Could not retrieve student records: ' + err.message);
        });
}

function closeStudentDetail(e) {
    if (!e || e.target.id === 'studentDetailModal') {
        document.getElementById('studentDetailModal').classList.remove('active');
    }
}
</script>
</body>
</html>