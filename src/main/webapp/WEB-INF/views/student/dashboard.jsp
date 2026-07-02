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
    <title>Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/core.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/icon-font.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/style.css">
</head>
<body>
    <jsp:include page="../fragments/header_student.jsp" flush="true" />
    <jsp:include page="../fragments/left_student.jsp" flush="true" />

    <div class="main-container">
        <div class="pd-ltr-20 xs-pd-20-10">
            
            <div class="card-box pd-20 height-100-p mb-30">
                <div class="row align-items-center">
                    <div class="col-md-4 text-center">
                        <img src="${pageContext.request.contextPath}/assets/vendors/images/banner-img.png" alt="">
                    </div>
                    <div class="col-md-8">
                        <h4 class="font-20 weight-500 mb-10 text-capitalize">
                            Xin chào sinh viên: 
                            <div class="weight-700 font-24 text-blue">
                                <c:out value="${not empty student.full_name ? student.full_name : 'Chưa cập nhật tên'}" />
                            </div>
                        </h4>
                        <p class="font-14 text-dark mb-5"><strong>Chuyên ngành:</strong> ${student.department}</p>
                        <p class="font-14 text-muted max-width-600">Chào mừng bạn đến với hệ thống tín chỉ. Bạn có thể bấm nút bên dưới để tiến hành đăng ký lớp môn học mới hoặc xem lịch học chi tiết dạng ô lịch biểu.</p>
                        <a href="${pageContext.request.contextPath}/student/registration" class="btn btn-primary mr-2">Đăng ký học phần</a>
                        <a href="${pageContext.request.contextPath}/student/schedules" class="btn btn-outline-info"> Xem thời khóa biểu</a>
                    </div>
                </div>
            </div>

            <div class="card-box pd-20 mb-30">
                <div class="clearfix mb-20">
                    <div class="pull-left">
                        <h4 class="text-blue h4">DANH SÁCH LỚP HỌC PHẦN ĐÃ ĐĂNG KÝ THÀNH CÔNG</h4>
                        <p class="mb-0">Số lượng học phần đã ghi nhận: <span class="badge badge-success font-14">${totalRegistered}</span></p>
                    </div>
                </div>
                <table class="table table-striped table-bordered">
                    <thead>
                        <tr class="table-info">
                            <th>Mã HP</th>
                            <th>Tên môn học / Lớp học phần</th>
                            <th>Giảng viên</th>
                            <th>Thứ</th>
                            <th>Ca học</th>
                            <th>Phòng học</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty registeredCourses}">
                                <tr>
                                    <td colspan="6" class="text-center text-muted py-3">Bạn chưa đăng ký thành công học phần nào trong học kỳ này.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="course" items="${registeredCourses}">
                                    <tr>
                                        <td><strong class="text-blue">${course.subject_code}</strong></td>
                                        <td><strong>${course.subject_name}</strong></td>
                                        <td>${course.lecturer}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${course.day_of_week == 8}">Chủ Nhật</c:when>
                                                <c:otherwise>Thứ ${course.day_of_week}</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>Ca ${course.slot}</td>
                                        <td><span class="badge badge-secondary">${course.room}</span></td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

        </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/core.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/script.min.js"></script>
</body>
</html>