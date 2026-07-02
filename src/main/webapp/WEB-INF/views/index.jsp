<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="vi" dir="ltr" class="landing-pages">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Cổng Đăng Ký Tín Chỉ - Hệ Thống Quản Lý Đào Tạo</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/core/libs.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/hope-ui.min.css?v=4.0.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/custom.min.css?v=4.0.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/dark.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/customizer.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/rtl.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/vendor/swiperSlider/swiper-bundle.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/landing-pages/assets/css/landing-pages.min.css">
</head>

<body class="body-bg landing-pages">
    <main class="main-content">
        <div class="position-relative">
            <jsp:include page="fragments/header.jsp"/>
        </div>
        
        <div class="banner-one-app" style="margin-bottom: 150px; padding-top: 60px;">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-sm-6 banner-one-img text-center ms-2 ms-sm-0">
                        <img src="https://eaut.edu.vn/wp-content/uploads/2023/12/Banner-1.png" alt="Đăng Ký Tín Chỉ" class="img-fluid rounded-3 shadow-sm" style="max-height: 380px;">
                    </div>
                    <div class="col-sm-6 inner-box">
                        <p class="mb-2 text-uppercase text-primary" style="letter-spacing: 1px; font-weight: 600;">
                            Hệ Thống Quản Lý Đào Tạo & Khảo Thí
                        </p>
                        <h1 class="text-secondary mb-4">Đăng Ký Học Phần<br><span class="text-primary">Nhanh Chóng - Chính Xác</span></h1>
                        <p class="text-secondary mb-4">Nền tảng hỗ trợ sinh viên chủ động xây dựng lộ trình học tập, tối ưu hóa thời gian và theo dõi tiến độ trực quan.</p>
                        <div class="d-flex align-items-center store-btn">
                            <a href="${pageContext.request.contextPath}/users" class="btn btn-primary px-4 py-2 mr-3">
                                <i class="icon-copy dw dw-user-1 mr-2"></i>Quản Lý Sinh Viên
                            </a>
                            <a href="#features-section" class="btn btn-outline-secondary px-4 py-2">
                                Tìm hiểu thêm
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div id="features-section" class="bg-secondary features-card py-5">
            <div class="container">
                <div class="row mx-2 mx-sm-0 align-items-center mb-4">
                    <div class="col-lg-6">
                        <span class="text-white text-uppercase" style="letter-spacing: 1px; font-weight: 500;">Tính năng cốt lõi</span>
                        <h2 class="text-white font-weight-bold mt-1">Cổng Thông Tin Tín Chỉ Apollo</h2>
                    </div>
                    <div class="col-lg-6">
                        <p class="text-white-50 mb-0 text-lg-end">Hệ thống áp dụng công nghệ đồng bộ thời gian thực giúp giảm thiểu tình trạng nghẽn mạng và tối ưu hóa thao tác xử lý hồ sơ đào tạo.</p>
                    </div>
                </div>
                
                <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-4 g-4">
                    <div class="col">
                        <div class="card services-box rounded-2 h-100 shadow-sm">
                            <div class="card-body d-flex flex-column justify-content-between">
                                <div>
                                    <h4 class="mb-3 text-primary font-weight-bold">Đăng Ký Linh Hoạt</h4>
                                    <p class="text-secondary">Tự do lựa chọn lớp học phần, thời gian học và giảng viên phù hợp với thời gian biểu cá nhân.</p>
                                </div>
                                <svg width="12" height="13" viewBox="0 0 12 13" fill="none" xmlns="http://www.w3.org/2000/svg" class="text-primary mt-2">
                                    <path d="M5.45109 0.343108L5.46396 1.36387L10.0063 1.42104L0.0568434 11.3704L0.787737 12.1013L10.7371 2.15194L10.7943 6.6942L11.8151 6.70706L11.736 0.422159L5.45109 0.343108Z" fill="currentColor" />
                                </svg>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col">
                        <div class="card services-box rounded-2 h-100 shadow-sm">
                            <div class="card-body d-flex flex-column justify-content-between">
                                <div>
                                    <h4 class="mb-3 text-primary font-weight-bold">Tra Cứu Học Tập</h4>
                                    <p class="text-secondary">Xem trực tuyến biểu điểm, tiến độ tích lũy chứng chỉ và thông tin học phí của từng học kỳ.</p>
                                </div>
                                <svg width="12" height="13" viewBox="0 0 12 13" fill="none" xmlns="http://www.w3.org/2000/svg" class="text-primary mt-2">
                                    <path d="M5.45109 0.343108L5.46396 1.36387L10.0063 1.42104L0.0568434 11.3704L0.787737 12.1013L10.7371 2.15194L10.7943 6.6942L11.8151 6.70706L11.736 0.422159L5.45109 0.343108Z" fill="currentColor" />
                                </svg>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col">
                        <div class="card services-box rounded-2 h-100 shadow-sm">
                            <div class="card-body d-flex flex-column justify-content-between">
                                <div>
                                    <h4 class="mb-3 text-primary font-weight-bold">Thời Khóa Biểu</h4>
                                    <p class="text-secondary">Hệ thống tự động xuất lịch học trực quan chống trùng lịch giữa các môn học tiên quyết.</p>
                                </div>
                                <svg width="12" height="13" viewBox="0 0 12 13" fill="none" xmlns="http://www.w3.org/2000/svg" class="text-primary mt-2">
                                    <path d="M5.45109 0.343108L5.46396 1.36387L10.0063 1.42104L0.0568434 11.3704L0.787737 12.1013L10.7371 2.15194L10.7943 6.6942L11.8151 6.70706L11.736 0.422159L5.45109 0.343108Z" fill="currentColor" />
                                </svg>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col">
                        <div class="card services-box rounded-2 h-100 shadow-sm">
                            <div class="card-body d-flex flex-column justify-content-between">
                                <div>
                                    <h4 class="mb-3 text-primary font-weight-bold">Quản Lý Tải Khoản</h4>
                                    <p class="text-secondary">Cho phép điều hướng nhanh tới phân hệ cấu hình CRUD quản lý danh sách thông tin sinh viên.</p>
                                </div>
                                <svg width="12" height="13" viewBox="0 0 12 13" fill="none" xmlns="http://www.w3.org/2000/svg" class="text-primary mt-2">
                                    <path d="M5.45109 0.343108L5.46396 1.36387L10.0063 1.42104L0.0568434 11.3704L0.787737 12.1013L10.7371 2.15194L10.7943 6.6942L11.8151 6.70706L11.736 0.422159L5.45109 0.343108Z" fill="currentColor" />
                                </svg>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="fragments/footer.jsp"/>

    <div id="back-to-top" style="display: none;">
        <a class="p-0 btn btn-primary btn-sm position-fixed top" id="top" href="#top" style="right: 20px; bottom: 20px;">
            <svg class="icon-30" width="30" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M5 15.5L12 8.5L19 15.5" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></path>
            </svg>
        </a>
    </div>
</body>
</html>