<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8" />
    <title>Quản Lý Tài Khoản</title>

    <link rel="apple-touch-icon" sizes="180x180" href="${pageContext.request.contextPath}/assets/vendors/images/apple-touch-icon.png" />
    <link rel="icon" type="image/png" sizes="32x32" href="${pageContext.request.contextPath}/assets/vendors/images/favicon-32x32.png" />
    <link rel="icon" type="image/png" sizes="16x16" href="${pageContext.request.contextPath}/assets/vendors/images/favicon-16x16.png" />

    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/core.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/icon-font.min.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/src/plugins/datatables/css/dataTables.bootstrap4.min.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/src/plugins/datatables/css/responsive.bootstrap4.min.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/style.css" />
    
    <style>
        .switch {
            position: relative;
            display: inline-block;
            width: 50px;
            height: 24px;
        }

        .switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }

        .slider {
            position: absolute;
            cursor: pointer;
            background-color: #ccc;
            transition: .4s;
            border-radius: 24px;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
        }

        .slider:before {
            position: absolute;
            content: "";
            height: 18px;
            width: 18px;
            left: 3px;
            bottom: 3px;
            background-color: white;
            transition: .4s;
            border-radius: 50%;
        }

        input:checked+.slider {
            background-color: #28a745;
        }

        input:checked+.slider:before {
            transform: translateX(26px);
        }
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
                    <div class="row">
                        <div class="col-md-6 col-sm-12">
                            <div class="title">
                                <h4>Danh sách người dùng</h4>
                            </div>
                            <nav aria-label="breadcrumb" role="navigation">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item">
                                        <a href="${pageContext.request.contextPath}/">Trang chủ</a>
                                    </li>
                                    <li class="breadcrumb-item active" aria-current="page">
                                        Tài khoản
                                    </li>
                                </ol>
                            </nav>
                        </div>
                    </div>
                </div>
                
                <div class="card-box mb-30">
                    <div class="pd-20">
                        <h4 class="text-blue h4">Danh sách Hệ Thống Tín Chỉ</h4>
                    </div>
                    <div class="pb-20">
                        <table class="data-table table stripe hover nowrap">
                            <thead>
                                <tr>
                                    <th>Tên đăng nhập</th>
                                    <th>Họ tên</th>
                                    <th>Email</th>
                                    <th>Vai Trò</th>
                                    <th>Khoa</th>
                                    <th>Trạng Thái</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="user" items="${users}">
                                    <tr>
                                        <td class="font-weight-bold text-dark">${user.username}</td>
                                        <td>${user.fullName}</td>
                                        <td>${user.email}</td>
                                        <td>
                                            ${user.role}
                                        </td>
                                        <td>
                                            ${user.department}
                                        </td>
                                        <td>
                                            <label class="switch">
                                                <input type="checkbox"
                                                       class="toggle-status"
                                                       data-username="${user.username}"
                                                       checked>
                                                <span class="slider round"></span>
                                            </label>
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
            if ($.fn.dataTable.isDataTable('.data-table')) {
                $('.data-table').DataTable().destroy();
            }

            $('.data-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    search: "Tìm kiếm:",
                    lengthMenu: "Hiển thị _MENU_ bản ghi",
                    info: "Hiển thị từ _START_ đến _END_ trên tổng số _TOTAL_ người dùng",
                    paginate: {
                        next: '<i class="ion-chevron-right"></i>',
                        previous: '<i class="ion-chevron-left"></i>'
                    }
                }
            });

            $(document).on('change', '.toggle-status', function() {
                var username = $(this).data('username');
                var isChecked = $(this).is(':checked');
                
                $.ajax({
                    url: '${pageContext.request.contextPath}/admin/users/toggle-status',
                    type: 'POST',
                    data: { 
                        username: username,
                        status: isChecked 
                    },
                    success: function(response) {
                        console.log("Cập nhật trạng thái thành công cho: " + username);
                    },
                    error: function(err) {
                        alert("Không thể kết nối đến máy chủ xử lý!");
                    }
                });
            });
        });
    </script>
</body>
</html>