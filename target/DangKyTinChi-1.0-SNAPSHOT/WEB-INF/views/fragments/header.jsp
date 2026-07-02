<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<nav class="nav navbar navbar-expand-xl navbar-light iq-navbar header-hover-menu">
    <div class="container-fluid navbar-inner">
        <div class="d-flex align-items-center justify-content-between w-100 landing-header">
            <a href="" class="navbar-brand m-0 d-xl-flex d-none align-items-center">
                <img src="https://cdn.haitrieu.com/wp-content/uploads/2021/10/Logo-DH-Cong-Nghe-Dong-A-EAUT-1024x1024.png" alt="EAUT Logo" class="img-fluid me-2" style="max-height: 90px; width: auto;">
            </a>

            <div class="d-flex align-items-center d-xl-none">
                <button data-trigger="navbar_main" class="d-xl-none btn btn-primary rounded-pill p-1 pt-0" type="button">
                    <svg width="20px" class="icon-20" viewBox="0 0 24 24">
                        <path fill="currentColor" d="M4,11V13H16L10.5,18.5L11.92,19.92L19.84,12L11.92,4.08L10.5,5.5L16,11H4Z"></path>
                    </svg>
                </button>

                <a href="index.php" class="navbar-brand ms-3 d-xl-none align-items-center">
                    <img src="https://cdn.haitrieu.com/wp-content/uploads/2021/10/Logo-DH-Cong-Nghe-Dong-A-EAUT-1024x1024.png" alt="Apollo Logo" class="img-fluid me-2" style="height: 90px; width: auto;">
                    <h5 class="logo-title mb-0">EAUT</h5>
                </a>
            </div>

            <ul class="d-block d-xl-none list-unstyled m-0">
                <li class="nav-item dropdown iq-responsive-menu ">
                    <div class="btn btn-sm bg-body" id="navbarDropdown-search-11" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <svg class="icon-20" width="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <circle cx="11.7669" cy="11.7666" r="8.98856" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></circle>
                            <path d="M18.0186 18.4851L21.5426 22" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></path>
                        </svg>
                    </div>
                    <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="navbarDropdown-search-11" style="width: 18rem;">
                        <li class="px-3 py-0">
                            <div class="form-group input-group mb-0">
                                <input type="text" class="form-control" placeholder="Search...">
                                <span class="input-group-text">
                                    <svg class="icon-20" width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <circle cx="11.7669" cy="11.7666" r="8.98856" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></circle>
                                        <path d="M18.0186 18.4851L21.5426 22" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></path>
                                    </svg>
                                </span>
                            </div>
                        </li>
                    </ul>
                </li>
            </ul>

            <nav id="navbar_main" class="mobile-offcanvas nav navbar navbar-expand-xl hover-nav horizontal-nav">
                <div class="container-fluid p-lg-0">
                    <div class="offcanvas-header px-0">
                        <a href="index.php" class="navbar-brand ms-3 d-xl-none align-items-center">
                            <img src="https://cdn.haitrieu.com/wp-content/uploads/2021/10/Logo-DH-Cong-Nghe-Dong-A-EAUT-1024x1024.png" alt="EAUT Logo" class="img-fluid me-2" style="max-height: 30px; width: auto;">
                        </a>
                        <button class="btn-close float-end px-3"></button>
                    </div>
                    <ul class="navbar-nav iq-nav-menu list-unstyled" id="header-menu">
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/">Trang chủ</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/about">Về chúng tôi</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/contact">Liên hệ</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/login">Đăng nhập</a></li>
                    </ul>
                </div>
            </nav>
        </div>
    </div>
</nav>