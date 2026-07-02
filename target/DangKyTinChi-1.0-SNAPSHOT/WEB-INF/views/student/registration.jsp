<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Đăng ký học phần</title>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/core.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/icon-font.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/style.css">
    <style>
        .semester-header { background: #f1f3f9; padding: 6px 12px; font-weight: bold; color: #1b00ff; border-left: 5px solid #1b00ff; margin: 15px 0 10px 0; font-size: 14px; }
        .table-registration th { background: #fafafa; font-weight: 600; font-size: 13px; }
        .badge-fail { background-color: #ffe3e3; color: #e53e3e; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
    </style>
</head>
<body>
    <jsp:include page="../fragments/header_student.jsp" flush="true" />
    <jsp:include page="../fragments/left_student.jsp" flush="true" />

    <div class="main-container">
        <div class="pd-ltr-20 xs-pd-20-10">
            
            <div class="card-box pd-20 mb-20">
                <div class="row mb-15">
                    <div class="col-md-7">
                        <h5 class="h5 text-blue mb-1">KẾT QUẢ ĐĂNG KÝ HỌC PHẦN</h5>
                        <p class="text-muted small">Năm học 2025-2026</p>
                    </div>
                    <div class="col-md-5 text-md-right text-left">
                        <span class="font-14 text-secondary">Số học phần đã đăng ký: <strong class="text-dark">${registeredCourses.size()}</strong></span><br>
                        <span class="font-14 text-secondary">Số tín chỉ học tập đã đăng ký: <strong class="text-danger">0</strong></span>
                    </div>
                </div>
                
                <table class="table table-bordered table-sm">
                    <thead>
                        <tr class="text-center table-active">
                            <th style="width: 5%">#</th>
                            <th>Lớp học phần</th>
                            <th>Thời gian & Địa điểm</th>
                            <th>Giảng viên</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty registeredCourses}">
                                <tr>
                                    <td colspan="5" class="text-center text-muted py-3">Chưa có học phần nào được đăng ký thành công.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="reg" items="${registeredCourses}" varStatus="loop">
                                    <tr>
                                        <td class="text-center">${loop.index + 1}</td>
                                        <td><strong>${reg.subject_name}</strong> (<small>${reg.subject_code}</small>)</td>
                                        <td>Thứ ${reg.day_of_week}, Ca ${reg.slot} (${reg.room})</td>
                                        <td>${reg.lecturer}</td>
                                        <td class="text-center">
                                            <button class="btn btn-sm btn-danger btn-cancel-reg" data-id="${reg.id}">
                                                Hủy lớp
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <div class="row">
                
                <div class="col-md-4 col-lg-3">
                    <div class="card-box pd-20 mb-20">
                        <h6 class="h6 text-blue mb-3">Tìm kiếm</h6>
                        <div class="custom-control custom-checkbox mb-2">
                            <input type="checkbox" class="custom-control-input" id="progress">
                            <label class="custom-control-label" for="progress">Học phần theo tiến độ</label>
                        </div>
                        <div class="custom-control custom-checkbox mb-2">
                            <input type="checkbox" class="custom-control-input" id="failed" checked>
                            <label class="custom-control-label" for="failed">Học phần không đạt</label>
                        </div>
                        <div class="custom-control custom-checkbox mb-4">
                            <input type="checkbox" class="custom-control-input" id="improve">
                            <label class="custom-control-label" for="improve">Học phần có thể cải thiện điểm</label>
                        </div>

                        <h6 class="h6 text-blue mb-3">Tìm kiếm theo học kỳ</h6>
                        <div class="row">
                            <c:forEach var="k" begin="1" end="8">
                                <div class="col-6 mb-2">
                                    <div class="custom-control custom-checkbox">
                                        <input type="checkbox" class="custom-control-input" id="hk${k}">
                                        <label class="custom-control-label" for="hk${k}">Học kỳ ${k}</label>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                        <button class="btn btn-sm btn-info btn-block mt-3"><i class="fa fa-refresh"></i> Hiển thị toàn bộ</button>
                    </div>
                </div>

                <div class="col-md-8 col-lg-9">
                    <div class="card-box pd-20 mb-20">
                        <span class="text-muted small d-block">CHƯƠNG TRÌNH ĐÀO TẠO</span>
                        <h5 class="h6 text-dark font-weight-bold mb-3">
                            Chuyên ngành: <span class="text-blue">${not empty user.department ? user.department : 'Chưa cập nhật chuyên ngành'}</span>
                        </h5>

                        <div class="semester-header">DANH SÁCH LỚP HỌC PHẦN ĐANG MỞ</div>

                        <table class="table table-hover table-registration">
                            <thead>
                                <tr>
                                    <th style="width: 12%">Mã HP</th>
                                    <th style="width: 45%">Học phần</th>
                                    <th style="width: 18%">Trạng thái ĐK</th>
                                    <th style="width: 25%" class="text-center">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty schedules}">
                                        <tr>
                                            <td colspan="4" class="text-center text-muted py-3">Không có lớp tín chỉ nào đang mở thuộc chuyên ngành của bạn.</td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="sch" items="${schedules}">
                                            <tr>
                                                <td><span class="text-blue font-weight-600">${sch.subject_code}</span></td>
                                                <td>
                                                    <strong>${sch.subject_name}</strong><br>
                                                    <small class="text-muted">GV: ${sch.lecturer} | Phòng: ${sch.room} (Sĩ số: ${sch.current_students}/${sch.max_students})</small>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${sch.reg_status == 'Đã đăng ký'}">
                                                            <span class="badge badge-success">Đã đăng ký</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-fail">Chưa ĐK</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-center">
                                                    <c:choose>
                                                        <c:when test="${sch.reg_status == 'Đã đăng ký'}">
                                                            <button class="btn btn-sm btn-secondary btn-cancel-reg" data-id="${sch.id}">
                                                                Hủy lớp
                                                            </button>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <button class="btn btn-sm btn-outline-primary btn-submit-reg" data-id="${sch.id}">
                                                                 Đăng ký
                                                            </button>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/core.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/script.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/process.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/layout-settings.js"></script>
    <script src="${pageContext.request.contextPath}/assets/src/plugins/datatables/js/jquery.dataTables.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/src/plugins/datatables/js/dataTables.bootstrap4.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/src/plugins/datatables/js/dataTables.responsive.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/src/plugins/datatables/js/responsive.bootstrap4.min.js"></script>
    <script>
        $(document).ready(function() {
            $(document).on('click', '.btn-submit-reg', function() {
                var scheduleId = $(this).data('id');
                if(confirm("Bạn muốn đăng ký lớp học phần này?")) {
                    $.ajax({
                        url: '${pageContext.request.contextPath}/student/registration/submit',
                        type: 'POST',
                        data: { scheduleId: scheduleId },
                        success: function(res) {
                            if(res === "SUCCESS") {
                                alert("Đăng ký lớp học thành công!");
                                window.location.reload();
                            } else if(res === "ALREADY") {
                                alert("Bạn đã đăng ký lớp học phần này rồi.");
                            } else {
                                alert("Lỗi hệ thống, vui lòng thử lại.");
                            }
                        }
                    });
                }
            });

            $(document).on('click', '.btn-cancel-reg', function() {
                var scheduleId = $(this).data('id');
                if(confirm("Bạn có chắc chắn muốn hủy đăng ký lớp học phần này?")) {
                    $.ajax({
                        url: '${pageContext.request.contextPath}/student/registration/cancel',
                        type: 'POST',
                        data: { scheduleId: scheduleId },
                        success: function(res) {
                            if(res === "SUCCESS") {
                                alert("Hủy đăng ký thành công!");
                                window.location.reload();
                            } else {
                                alert("Không tìm thấy dữ liệu đăng ký hợp lệ.");
                            }
                        }
                    });
                }
            });
        });
    </script>
</body>
</html>