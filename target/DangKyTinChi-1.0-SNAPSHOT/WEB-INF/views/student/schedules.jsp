<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- BỔ SUNG 2 DÒNG IMPORT NÀY VÀO ĐẦU FILE JSP --%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.fasterxml.jackson.databind.ObjectMapper" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Thời Khóa Biểu</title>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/core.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/icon-font.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/style.css">    
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/schedule.css">

    
    <style>
        .timetable-grid { display: grid; grid-template-columns: 100px repeat(7, 1fr); gap: 2px; background-color: #e0e0e0; border: 2px solid #dcdcdc; border-radius: 4px; overflow: hidden; }
        .grid-cell { background-color: #fff; padding: 10px; min-height: 90px; display: flex; flex-direction: column; justify-content: center; align-items: center; transition: all 0.2s; }
        .grid-header { background-color: #2c3e50; color: #fff; font-weight: bold; min-height: 50px; text-align: center; }
        .grid-time-column { background-color: #f8f9fa; font-weight: 600; color: #333; border-right: 2px solid #e0e0e0; text-align: center; }
        
        .tile-course { background-color: #0078d4 !important; color: white !important; padding: 8px; border-radius: 0px; width: 100%; height: 100%; display: flex; flex-direction: column; justify-content: space-between; text-align: left; font-size: 12px; box-shadow: inset 0 0 0 1px rgba(255,255,255,0.2); cursor: pointer; position: relative; }
        .tile-course:hover { filter: brightness(1.1); transform: scale(1.02); z-index: 10; }
        .tile-subject { font-weight: 700; font-size: 13px; line-height: 1.3; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; }
        .tile-room { background: rgba(0, 0, 0, 0.2); padding: 2px 6px; font-weight: 600; font-size: 11px; align-self: flex-start; margin-top: 5px; }
        .tile-lecturer { font-size: 11px; opacity: 0.9; text-align: right; }
        
        .week-navigator { background: #fff; padding: 15px; border-radius: 6px; display: flex; align-items: center; justify-content: space-between; margin-bottom: 15px; box-shadow: 0 1px 3px rgba(0,0,0,0.05); }
        .current-week-label { font-size: 16px; font-weight: 700; color: #0078d4; }
    </style>
</head>
<body>
    <jsp:include page="../fragments/header_student.jsp" flush="true" />
    <jsp:include page="../fragments/left_student.jsp" flush="true" />

    <div class="main-container">
        <div class="pd-ltr-20 xs-pd-20-10">
            
            <div class="page-header">
                <div class="row">
                    <div class="col-sm-12">
                        <div class="title"><h4>Thời khóa biểu cá nhân</h4></div>
                    </div>
                </div>
            </div>

            <div class="week-navigator">
                <button class="btn btn-outline-primary btn-sm" id="btn-prev-week">
                    <i class="ion-chevron-left"></i> Tuần trước
                </button>
                <div class="current-week-label" id="week-display-label">
                    Từ ngày dd/mm/yyyy Đến ngày dd/mm/yyyy
                </div>
                <button class="btn btn-outline-primary btn-sm" id="btn-next-week">
                    Tuần sau <i class="ion-chevron-right"></i>
                </button>
            </div>

            <div class="card-box pd-20 mb-30" style="overflow-x: auto;">
                <div class="timetable-grid" style="min-width: 900px;">
                    
                    <div class="grid-cell grid-header">Ca / Thứ</div>
                    <div class="grid-cell grid-header">Thứ 2<br><small id="date-col-2"></small></div>
                    <div class="grid-cell grid-header">Thứ 3<br><small id="date-col-3"></small></div>
                    <div class="grid-cell grid-header">Thứ 4<br><small id="date-col-4"></small></div>
                    <div class="grid-cell grid-header">Thứ 5<br><small id="date-col-5"></small></div>
                    <div class="grid-cell grid-header">Thứ 6<br><small id="date-col-6"></small></div>
                    <div class="grid-cell grid-header">Thứ 7<br><small id="date-col-7"></small></div>
                    <div class="grid-cell grid-header">Chủ Nhật<br><small id="date-col-8"></small></div>

                    <c:forEach var="slot" begin="1" end="5">
                        <div class="grid-cell grid-time-column">
                            Ca ${slot}
                            <small class="text-muted d-block" style="font-size: 10px; font-weight: normal;">
                                <c:choose>
                                    <c:when test="${slot == 1}">07:00-09:15</c:when>
                                    <c:when test="${slot == 2}">09:30-11:45</c:when>
                                    <c:when test="${slot == 3}">12:30-14:45</c:when>
                                    <c:when test="${slot == 4}">15:00-17:15</c:when>
                                    <c:when test="${slot == 5}">18:00-20:15</c:when>
                                </c:choose>
                            </small>
                        </div>
                        
                        <c:forEach var="day" begin="2" end="8">
                            <div class="grid-cell" id="cell-${day}-${slot}">
                                </div>
                        </c:forEach>
                    </c:forEach>
                    
                </div>
            </div>

        </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/core.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/script.min.js"></script>

    <script>
        <%
            List<Map<String, Object>> list = (List<Map<String, Object>>) request.getAttribute("mySchedules");
            String jsonSchedules = new ObjectMapper().writeValueAsString(list);
        %>
        const rawSchedules = <%= jsonSchedules %>;

        let currentMonday = getMondayOfCurrentWeek(new Date());

        function getMondayOfCurrentWeek(d) {
            let date = new Date(d);
            let day = date.getDay();
            let diff = date.getDate() - day + (day === 0 ? -6 : 1); 
            return new Date(date.setDate(diff));
        }

        function formatDate(date) {
            let d = new Date(date),
                month = '' + (d.getMonth() + 1),
                day = '' + d.getDate(),
                year = d.getFullYear();
            if (month.length < 2) month = '0' + month;
            if (day.length < 2) day = '0' + day;
            return [year, month, day].join('-');
        }

        function renderTimetable() {
            let mondayStr = currentMonday.toLocaleDateString('vi-VN');
            let sunday = new Date(currentMonday);
            sunday.setDate(currentMonday.getDate() + 6);
            let sundayStr = sunday.toLocaleDateString('vi-VN');
            $('#week-display-label').text("Tuần học: Từ " + mondayStr + " Đến " + sundayStr);

            for (let i = 0; i < 7; i++) {
                let targetDate = new Date(currentMonday);
                targetDate.setDate(currentMonday.getDate() + i);
                let colId = "#date-col-" + (i + 2);
                $(colId).text(targetDate.getDate() + "/" + (targetDate.getMonth() + 1));
            }

            for (let slot = 1; slot <= 5; slot++) {
                for (let day = 2; day <= 8; day++) {
                    $("#cell-" + day + "-" + slot).empty();
                }
            }

            rawSchedules.forEach(course => {
                let startLimit = new Date(course.start_date);
                let endLimit = new Date(course.end_date);
                
                let currentWeekEnd = new Date(currentMonday);
                currentWeekEnd.setDate(currentMonday.getDate() + 6);

                if (currentWeekEnd >= startLimit && currentMonday <= endLimit) {
                    let cellId = "#cell-" + course.day_of_week + "-" + course.slot;
                    
                    let tileHtml = `
                        <div class="tile-course">
                            <div class="tile-subject">\${course.subject_name}</div>
                            <div class="d-flex justify-content-between align-items-center w-100 mt-2">
                                <span class="tile-room">\${course.room}</span>
                                <span class="tile-lecturer text-truncate" style="max-width: 80px;">\${course.lecturer}</span>
                            </div>
                        </div>
                    `;
                    $(cellId).html(tileHtml);
                }
            });
        }

        $('#btn-prev-week').click(function() {
            currentMonday.setDate(currentMonday.getDate() - 7);
            renderTimetable();
        });

        $('#btn-next-week').click(function() {
            currentMonday.setDate(currentMonday.getDate() + 7);
            renderTimetable();
        });

        renderTimetable();
    </script>
</body>
</html>