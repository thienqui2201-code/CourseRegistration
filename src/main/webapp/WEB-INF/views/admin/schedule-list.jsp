<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Quản Lý Lịch Học Tín Chỉ</title>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/core.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/icon-font.min.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/src/plugins/datatables/css/dataTables.bootstrap4.min.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/src/plugins/datatables/css/responsive.bootstrap4.min.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/style.css" />
    
    <style>
        .switch { position: relative; display: inline-block; width: 45px; height: 22px; }
        .switch input { opacity: 0; width: 0; height: 0; }
        .slider { position: absolute; cursor: pointer; background-color: #ccc; transition: .4s; border-radius: 22px; top: 0; left: 0; right: 0; bottom: 0; }
        .slider:before { position: absolute; content: ""; height: 16px; width: 16px; left: 3px; bottom: 3px; background-color: white; transition: .4s; border-radius: 50%; }
        input:checked+.slider { background-color: #28a745; }
        input:checked+.slider:before { transform: translateX(23px); }
    </style>
</head>
<body>
    <jsp:include page="../fragments/header_admin.jsp"/>
    <jsp:include page="../fragments/right_admin.jsp"/>
    <jsp:include page="../fragments/left_admin.jsp"/>

    <div class="mobile-menu-overlay"></div>

    <div class="main-container">
        <div class="pd-ltr-20 xs-pd-20-10">
            <div class="min-height-200px">
                <div class="page-header">
                    <div class="row align-items-center">
                        <div class="col-md-6">
                            <div class="title"><h4>Quản lý lịch học tín chỉ</h4></div>
                            <nav aria-label="breadcrumb">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Trang chủ</a></li>
                                    <li class="breadcrumb-item active" aria-current="page">Lịch đăng ký tín chỉ</li>
                                </ol>
                            </nav>
                        </div>
                        <div class="col-md-6 text-right">
                            <button class="btn btn-primary" data-toggle="modal" data-target="#addScheduleModal">
                               Tạo lịch học mới
                            </button>
                        </div>
                    </div>
                </div>
                
                <div class="card-box mb-30">
                    <div class="pd-20"><h4 class="text-blue h4">Danh sách các lớp tín chỉ đang mở</h4></div>
                    <div class="pb-20">
                        <table class="data-table table stripe hover nowrap">
                            <thead>
                                <tr>
                                    <th>Môn học</th>
                                    <th>Thời gian học</th>
                                    <th>Thời hạn môn</th> <th>Phòng</th>
                                    <th>Giảng viên</th>
                                    <th>Sĩ số</th>
                                    <th>Trạng thái lớp</th>
                                    <th class="datatable-nosort">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="sch" items="${schedules}">
                                    <tr>
                                        <td>
                                            <span class="font-weight-bold text-dark">[${sch.subjectCode}]</span><br/>
                                            <small class="text-muted">${sch.subjectName}</small>
                                        </td>
                                        <td>
                                            <span class="badge badge-pill badge-outline-dark">
                                                <c:choose>
                                                    <c:when test="${sch.dayOfWeek == 8}">Chủ Nhật</c:when>
                                                    <c:otherwise>Thứ ${sch.dayOfWeek}</c:otherwise>
                                                </c:choose>
                                            </span>
                                            <span class="badge badge-pill badge-outline-info">Ca ${sch.slot}</span>
                                        </td>
                                        <td>
                                            <small class="d-block text-dark">Từ: <span class="weight-500">${sch.startDate}</span></small>
                                            <small class="d-block text-secondary">Đến: <span class="weight-500">${sch.endDate}</span></small>
                                        </td>
                                        <td><span class="text-blue font-weight-500">${sch.room}</span></td>
                                        <td>${sch.lecturer}</td>
                                        <td>
                                            <span class="weight-600">${sch.currentStudents}</span>/${sch.maxStudents}
                                            <div class="progress m-0" style="height: 5px;">
                                                <div class="progress-bar bg-success" role="progressbar" style="width: ${(sch.currentStudents/sch.maxStudents)*100}%"></div>
                                            </div>
                                        </td>
                                        <td>
                                            <label class="switch">
                                                <input type="checkbox" class="toggle-status" data-id="${sch.id}" <c:if test="${sch.status == 1}">checked</c:if>>
                                                <span class="slider round"></span>
                                            </label>
                                        </td>
                                        <td>
                                            <button class="btn btn-sm btn-outline-primary btn-edit" data-id="${sch.id}">Sửa</button>
                                            <a href="${pageContext.request.contextPath}/admin/schedules/delete/${sch.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Bạn có chắc chắn muốn xóa lớp này?')">Xóa</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="addScheduleModal" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-blue">Mở lớp tín chỉ mới</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <form action="${pageContext.request.contextPath}/admin/schedules/save" method="POST">
                    <input type="hidden" name="isEdit" value="false" />
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 form-group">
                                <label>Môn học áp dụng <span class="text-danger">*</span></label>
                                <select name="subjectCode" class="form-control" required>
                                    <option value="">-- Chọn môn học --</option>
                                    <c:forEach var="sub" items="${subjects}">
                                        <option value="${sub.subjectCode}">${sub.subjectName} (${sub.subjectCode})</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Giảng viên phụ trách <span class="text-danger">*</span></label>
                                <input type="text" name="lecturer" class="form-control" required placeholder="Nhập tên giảng viên" />
                            </div>
                            <div class="col-md-4 form-group">
                                <label>Thứ học <span class="text-danger">*</span></label>
                                <select name="dayOfWeek" class="form-control" required>
                                    <option value="2">Thứ 2</option><option value="3">Thứ 3</option>
                                    <option value="4">Thứ 4</option><option value="5">Thứ 5</option>
                                    <option value="6">Thứ 6</option><option value="7">Thứ 7</option>
                                    <option value="8">Chủ Nhật</option>
                                </select>
                            </div>
                            <div class="col-md-4 form-group">
                                <label>Ca học (Kíp) <span class="text-danger">*</span></label>
                                <select name="slot" class="form-control" required>
                                    <option value="1">Ca 1 (07:00 - 09:15)</option>
                                    <option value="2">Ca 2 (09:30 - 11:45)</option>
                                    <option value="3">Ca 3 (12:30 - 14:45)</option>
                                    <option value="4">Ca 4 (15:00 - 17:15)</option>
                                    <option value="5">Ca 5 (18:00 - 20:15)</option>
                                </select>
                            </div>
                            <div class="col-md-4 form-group">
                                <label>Phòng học <span class="text-danger">*</span></label>
                                <input type="text" name="room" class="form-control" required placeholder="Ví dụ: A1-302" />
                            </div>
                            
                            <div class="col-md-6 form-group">
                                <label>Ngày bắt đầu môn học <span class="text-danger">*</span></label>
                                <input type="date" name="startDate" class="form-control" required />
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Ngày kết thúc môn học <span class="text-danger">*</span></label>
                                <input type="date" name="endDate" class="form-control" required />
                            </div>
                            
                            <div class="col-md-6 form-group">
                                <label>Sĩ số tối đa <span class="text-danger">*</span></label>
                                <input type="number" name="maxStudents" class="form-control" value="50" min="10" max="150" required />
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Trạng thái đăng ký <span class="text-danger">*</span></label>
                                <select name="status" class="form-control">
                                    <option value="1">Mở đăng ký ngay</option>
                                    <option value="0">Tạm khóa lớp</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Lưu dữ liệu</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="editScheduleModal" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-blue">Chỉnh sửa lớp học tín chỉ</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <form action="${pageContext.request.contextPath}/admin/schedules/save" method="POST">
                    <input type="hidden" name="isEdit" value="true" />
                    <input type="hidden" name="id" id="edit_id" />
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 form-group">
                                <label>Môn học áp dụng <span class="text-danger">*</span></label>
                                <select name="subjectCode" id="edit_subjectCode" class="form-control" required>
                                    <c:forEach var="sub" items="${subjects}">
                                        <option value="${sub.subjectCode}">${sub.subjectName} (${sub.subjectCode})</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Giảng viên phụ trách <span class="text-danger">*</span></label>
                                <input type="text" name="lecturer" id="edit_lecturer" class="form-control" required />
                            </div>
                            <div class="col-md-4 form-group">
                                <label>Thứ học <span class="text-danger">*</span></label>
                                <select name="dayOfWeek" id="edit_dayOfWeek" class="form-control" required>
                                    <option value="2">Thứ 2</option><option value="3">Thứ 3</option>
                                    <option value="4">Thứ 4</option><option value="5">Thứ 5</option>
                                    <option value="6">Thứ 6</option><option value="7">Thứ 7</option>
                                    <option value="8">Chủ Nhật</option>
                                </select>
                            </div>
                            <div class="col-md-4 form-group">
                                <label>Ca học <span class="text-danger">*</span></label>
                                <select name="slot" id="edit_slot" class="form-control" required>
                                    <option value="1">Ca 1</option><option value="2">Ca 2</option>
                                    <option value="3">Ca 3</option><option value="4">Ca 4</option>
                                    <option value="5">Ca 5</option>
                                </select>
                            </div>
                            <div class="col-md-4 form-group">
                                <label>Phòng học <span class="text-danger">*</span></label>
                                <input type="text" name="room" id="edit_room" class="form-control" required />
                            </div>
                            
                            <div class="col-md-6 form-group">
                                <label>Ngày bắt đầu môn học <span class="text-danger">*</span></label>
                                <input type="date" name="startDate" id="edit_startDate" class="form-control" required />
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Ngày kết thúc môn học <span class="text-danger">*</span></label>
                                <input type="date" name="endDate" id="edit_endDate" class="form-control" required />
                            </div>
                            
                            <div class="col-md-6 form-group">
                                <label>Sĩ số tối đa <span class="text-danger">*</span></label>
                                <input type="number" name="maxStudents" id="edit_maxStudents" class="form-control" required />
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Trạng thái đăng ký <span class="text-danger">*</span></label>
                                <select name="status" id="edit_status" class="form-control">
                                    <option value="1">Mở đăng ký</option>
                                    <option value="0">Tạm khóa lớp</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Cập nhật</button>
                    </div>
                </form>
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
            $('.data-table').DataTable({
                responsive: true,
                autoWidth: false,
                columnDefs: [{ targets: "datatable-nosort", orderable: false }],
                language: {
                    search: "Tìm nhanh lớp:",
                    lengthMenu: "Hiển thị _MENU_ lớp học",
                    info: "Đang xem _START_ đến _END_ trong tổng số _TOTAL_ lớp tín chỉ",
                    paginate: { next: '<i class="ion-chevron-right"></i>', previous: '<i class="ion-chevron-left"></i>' }
                }
            });

            $(document).on('click', '.btn-edit', function() {
                var scheduleId = $(this).data('id');
                
                $.ajax({
                    url: '${pageContext.request.contextPath}/admin/schedules/api/' + scheduleId,
                    type: 'GET',
                    dataType: 'json',
                    success: function(data) {
                        if(data) {
                            $('#edit_id').val(data.id);
                            $('#edit_subjectCode').val(data.subjectCode);
                            $('#edit_lecturer').val(data.lecturer);
                            $('#edit_dayOfWeek').val(data.dayOfWeek);
                            $('#edit_slot').val(data.slot);
                            $('#edit_room').val(data.room);
                            $('#edit_maxStudents').val(data.maxStudents);
                            
                            // Bắn dữ liệu Ngày bắt đầu và Ngày kết thúc vào Modal Sửa lớp
                            $('#edit_startDate').val(data.startDate);
                            $('#edit_endDate').val(data.endDate);
                            
                            $('#edit_status').val(data.status);
                            
                            $('#editScheduleModal').modal('show');
                        }
                    },
                    error: function() { alert("Không thể tải thông tin lớp học này!"); }
                });
            });

            $(document).on('change', '.toggle-status', function() {
                var id = $(this).data('id');
                var isChecked = $(this).is(':checked');
                $.ajax({
                    url: '${pageContext.request.contextPath}/admin/schedules/toggle-status',
                    type: 'POST',
                    data: { id: id, status: isChecked },
                    success: function(res) { if(res !== "SUCCESS") alert("Lỗi xử lý trạng thái!"); },
                    error: function() { alert("Lỗi kết nối máy chủ!"); }
                });
            });
        });
    </script>
</body>
</html>