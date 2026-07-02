<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8" />
    <title>
        <c:choose>
            <c:when test="${isEdit}">Chỉnh Sửa Môn Học</c:when>
            <c:otherwise>Thêm Môn Học Mới</c:otherwise>
        </c:choose>
    </title>
    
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
                                        <c:when test="${isEdit}">Chỉnh sửa thông tin môn học</c:when>
                                        <c:otherwise>Thêm môn học tín chỉ mới</c:otherwise>
                                    </c:choose>
                                </h4>
                            </div>
                            <nav aria-label="breadcrumb" role="navigation">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Trang chủ</a></li>
                                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/subjects">Quản lý môn học</a></li>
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
                        <h4 class="text-blue h4">Thông tin chi tiết môn học</h4>
                    </div>
                    
                    <%-- Hiển thị thông báo lỗi nếu có trùng mã môn học hoặc lỗi dữ liệu --%>
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <strong>Lỗi!</strong> ${error}
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                    </c:if>

                    <div class="pb-20">
                    
                        <form:form method="POST" action="${pageContext.request.contextPath}/admin/subjects/save" modelAttribute="subject">
                            
                            <input type="hidden" name="isEdit" value="${isEdit ? true : false}" />

                            <div class="row">
                                <%-- Mã môn học (Khóa chính - Không cho sửa khi đang ở chế độ Edit) --%>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Mã môn học <span class="text-danger">*</span></label>
                                        <form:input path="subjectCode" class="form-control" required="required" placeholder="Ví dụ: INT1306" readonly="${isEdit}" />
                                    </div>
                                </div>

                                <%-- Tên môn học --%>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Tên môn học <span class="text-danger">*</span></label>
                                        <form:input path="subjectName" class="form-control" required="required" placeholder="Ví dụ: Cấu trúc dữ liệu và giải thuật" />
                                    </div>
                                </div>

                                <%-- Số tín chỉ --%>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Số tín chỉ <span class="text-danger">*</span></label>
                                        <form:input path="credits" type="number" min="1" max="10" class="form-control" required="required" placeholder="Nhập số từ 1 - 10" />
                                    </div>
                                </div>

                                <%-- Khoa / Bộ môn quản lý --%>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Khoa / Bộ môn quản lý <span class="text-danger">*</span></label>
                                        <form:input path="department" class="form-control" required="required" placeholder="Ví dụ: Công nghệ thông tin" />
                                    </div>
                                </div>

                                <%-- Trạng thái môn học --%>
                                <div class="col-md-12">
                                    <div class="form-group">
                                        <label>Trạng thái mở lớp đăng ký <span class="text-danger">*</span></label>
                                        <form:select path="status" class="form-control" required="required">
                                            <form:option value="1">Mở đăng ký tín chỉ (Active)</form:option>
                                            <form:option value="0">Khóa / Tạm dừng đăng ký (Inactive)</form:option>
                                        </form:select>
                                    </div>
                                </div>
                            </div>

                            <div class="mt-4">
                                <button type="submit" class="btn btn-primary px-4">
                                    <c:choose><c:when test="${isEdit}">Cập nhật dữ liệu</c:when><c:otherwise>Lưu môn học</c:otherwise></c:choose>
                                </button>
                                <a href="${pageContext.request.contextPath}/admin/subjects" class="btn btn-secondary px-4 ml-2">Quay lại danh sách</a>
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