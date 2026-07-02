<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8" />
    <title><c:choose><c:when test="${isEdit}">Chỉnh Sửa Người Dùng</c:when><c:otherwise>Thêm Người Dùng</c:otherwise></c:choose></title>
    
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
    
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/core.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/icon-font.min.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/vendors/styles/style.css" />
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
                                <h4>
                                    <c:choose>
                                        <c:when test="${isEdit}">Chỉnh sửa thông tin người dùng</c:when>
                                        <c:otherwise>Thêm người dùng mới</c:otherwise>
                                    </c:choose>
                                </h4>
                            </div>
                            <nav aria-label="breadcrumb" role="navigation">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Trang chủ</a></li>
                                    <li class="breadcrumb-item active" aria-current="page">
                                        <c:choose><c:when test="${isEdit}">Chỉnh sửa</c:when><c:otherwise>Thêm mới</c:otherwise></c:choose>
                                    </li>
                                </ol>
                            </nav>
                        </div>
                    </div>
                </div>

                <div class="pd-20 card-box mb-30">
                    <div class="pd-20 mb-10">
                        <h4 class="text-blue h4">Thông tin chi tiết dữ liệu</h4>
                    </div>
                    <div class="pb-20">
                        <form:form method="POST" action="${pageContext.request.contextPath}/admin/users/save" modelAttribute="user">
                            <input type="hidden" name="isEdit" value="${isEdit ? true : false}" />

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Tên đăng nhập (Username) <span class="text-danger">*</span></label>
                                        <form:input path="username" class="form-control" required="required" readonly="${isEdit}" />
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Mật khẩu <c:if test="${!isEdit}"><span class="text-danger">*</span></c:if></label>
                                        <form:password path="password" class="form-control" required="${!isEdit ? 'required' : ''}" showPassword="true" />
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Họ và tên <span class="text-danger">*</span></label>
                                        <form:input path="fullName" class="form-control" required="required" />
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Email <span class="text-danger">*</span></label>
                                        <form:input path="email" type="email" class="form-control" required="required" />
                                    </div>
                                </div>

                                <div class="col-md-12">
                                    <div class="form-group">
                                        <label>Vai trò hệ thống <span class="text-danger">*</span></label>
                                        <form:select path="role" class="form-control" required="required">
                                            <form:option value="student">Học viên (Student)</form:option>
                                            <form:option value="admin">Quản trị viên (Admin)</form:option>
                                        </form:select>
                                    </div>
                                </div>

                                <div class="col-md-12">
                                    <div class="form-group">
                                        <label>Khoa / Phòng ban <span class="text-danger">*</span></label>
                                        <form:select path="department" class="form-control" required="required">
                                            <form:option value="">-- Chọn Khoa --</form:option>
                                            <form:option value="Công nghệ thông tin">Công nghệ thông tin</form:option>
                                            <form:option value="Điện tử viễn thông">Khoa học máy tính</form:option>
                                            <form:option value="DTVT">Điện tử viễn thông</form:option>
                                            <form:option value="Kỹ thuật xây dựng">Kỹ thuật xây dựng</form:option>
                                            <form:option value="Cơ khí">Cơ khí</form:option>
                                            <form:option value="Quản trị kinh doanh">Quản trị kinh doanh</form:option>
                                            <form:option value="Kế toán - Kiểm toán">Kế toán - Kiểm toán</form:option>
                                            <form:option value="Ngôn ngữ Anh">Ngôn ngữ Anh</form:option>
                                            <form:option value="Luật">Luật</form:option>
                                            <form:option value="Y Dược">Y Dược</form:option>
                                        </form:select>
                                    </div>
                                </div>
                            </div>

                            <div class="mt-4">
                                <button type="submit" class="btn btn-primary px-4">
                                    <c:choose><c:when test="${isEdit}">Cập nhật dữ liệu</c:when><c:otherwise>Lưu thành viên</c:otherwise></c:choose>
                                </button>
                                <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-secondary px-4 ml-2">Quay lại</a>
                            </div>
                        </form:form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/core.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/script.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/process.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/layout-settings.js"></script>
</body>

</html>