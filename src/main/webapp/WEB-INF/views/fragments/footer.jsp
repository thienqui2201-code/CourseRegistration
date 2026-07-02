<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<footer>
    <div class="bg-secondary inner-box py-5">
        <div class="container">
            <div class="row">

                <div class="col-lg-4 col-md-6 mb-4 mb-lg-0">
                    <a href="${pageContext.request.contextPath}/" class="navbar-brand d-flex align-items-center mb-3">
                        <svg class="icon-30 text-primary" width="30" viewBox="0 0 30 30" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M5 12L15 5L25 12L15 19L5 12Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                            <path d="M5 12V21L15 26L25 21V12" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                        </svg>
                        <h4 class="logo-title ms-3 text-white mb-0">DangKy Portal</h4>
                    </a>
                    <p class="text-white-50 my-4 pe-3">
                        Cổng thông tin đào tạo trực tuyến dành cho Sinh viên và Giảng viên. Hỗ trợ đăng ký tín chỉ học phần, theo dõi tiến độ học tập và quản lý điểm số theo chuẩn niên chế & tín chỉ.
                    </p>

                    <div class="d-flex align-items-center mb-3 text-white">
                        <i class="fas fa-phone-alt text-primary fa-lg"></i>
                        <div class="ms-3">
                            <small class="d-block text-white-50">Hotline Phòng Đào Tạo</small>
                            <a href="tel:18006655" class="text-white text-decoration-none fw-bold">1800 6655</a>
                        </div>
                    </div>

                    <div class="d-flex align-items-center text-white">
                        <i class="fas fa-envelope text-primary fa-lg"></i>
                        <div class="ms-3">
                            <small class="d-block text-white-50">Hỗ trợ kỹ thuật & Khảo thí</small>
                            <a href="mailto:support@apollo.edu.vn" class="text-white text-decoration-none">support@apollo.edu.vn</a>
                        </div>
                    </div>
                </div>

                <div class="col-lg-2 col-md-6 mb-4 mb-lg-0">
                    <h5 class="mb-4 text-white position-relative pb-2 border-bottom border-primary border-2 d-inline-block">Phân Hệ Học Tập</h5>
                    <ul class="m-0 p-0 list-unstyled text-white-50">
                        <li class="mb-3"><a href="${pageContext.request.contextPath}/" class="text-reset text-decoration-none hover-white">Đăng ký học phần</a></li>
                        <li class="mb-3"><a href="#" class="text-reset text-decoration-none hover-white">Thời khóa biểu tuần</a></li>
                        <li class="mb-3"><a href="#" class="text-reset text-decoration-none hover-white">Tra cứu lịch thi</a></li>
                        <li class="mb-3"><a href="#" class="text-reset text-decoration-none hover-white">Khảo sát ý kiến môn học</a></li>
                        <li><a href="#" class="text-reset text-decoration-none hover-white">Đăng ký tốt nghiệp</a></li>
                    </ul>
                </div>

                <div class="col-lg-2 col-md-6 mb-4 mb-sm-0">
                    <h5 class="mb-4 text-white position-relative pb-2 border-bottom border-primary border-2 d-inline-block">Dịch Vụ Sinh Viên</h5>
                    <ul class="m-0 p-0 list-unstyled text-white-50">
                        <li class="mb-3"><a href="${pageContext.request.contextPath}/users" class="text-reset text-decoration-none hover-white">Danh sách sinh viên</a></li>
                        <li class="mb-3"><a href="#" class="text-reset text-decoration-none hover-white">Tra cứu bảng điểm tổng kết</a></li>
                        <li class="mb-3"><a href="#" class="text-reset text-decoration-none hover-white">Học phí & Công nợ</a></li>
                        <li class="mb-3"><a href="#" class="text-reset text-decoration-none hover-white">Biểu mẫu trực tuyến</a></li>
                        <li class="mb-3"><a href="#" class="text-reset text-decoration-none hover-white">Thông báo từ Ban giám hiệu</a></li>
                        <li><a href="#" class="text-reset text-decoration-none hover-white">Sổ tay sinh viên</a></li>
                    </ul>
                </div>

                <div class="col-lg-4 col-md-6">
                    <h5 class="mb-4 text-white position-relative pb-2 border-bottom border-primary border-2 d-inline-block">Nhận Thông Báo Giáo Vụ</h5>
                    <p class="text-white-50 mb-3">Nhập Email sinh viên định danh của trường (với đuôi @apollo.edu.vn) để nhận cảnh báo về việc đăng ký học phần, lịch thi đột xuất.</p>

                    <div class="input-group mb-4 custom-newsletter">
                        <input type="email" class="form-control bg-dark border-0 text-white ps-3" placeholder="Mã số sinh viên hoặc Email cá nhân" aria-label="Subscriber Email">
                        <button class="btn btn-primary text-white" type="button">
                            <i class="fas fa-paper-plane"></i> Đăng ký
                        </button>
                    </div>
                </div>
            </div>

            <div class="row mt-4 pt-4 border-top border-dark">
                <div class="col-12 text-white-50 font-size-sm">
                    <p class="mb-1"><i class="fas fa-building me-2"></i> <strong>Hệ thống Đại học Công nghệ & Quản lý Đào tạo Tín chỉ DangKy</strong></p>
                    <p class="mb-0"><i class="fas fa-map-marker-alt me-2"></i> Trụ sở chính: Khu đô thị đại học, Đường quản lý công nghệ cao, TP. Hà Nội, Việt Nam.</p>
                </div>
            </div>
        </div>
    </div>

    <div class="footer-bottom bg-dark">
        <div class="container py-3">
            <div class="row align-items-center">
                <div class="col-md-6 text-center text-md-start text-white-50">
                    <p class="mb-0 font-size-sm">
                        &copy; <script>
                            document.write(new Date().getFullYear())
                        </script> DangKy University Portal
                    </p>
                </div>
                <div class="col-md-6 text-center text-md-end text-white-50 mt-2 mt-md-0 font-size-sm">
                    <a href="#" class="text-reset text-decoration-none me-3 hover-white">Chính sách bảo mật thông tin</a>
                    <a href="#" class="text-reset text-decoration-none hover-white">Quy chế đào tạo tín chỉ</a>
                </div>
            </div>
        </div>
    </div>
</footer>