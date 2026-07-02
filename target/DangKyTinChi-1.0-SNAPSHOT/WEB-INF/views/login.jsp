<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="vi" dir="ltr" class="landing-pages">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Đăng Nhập - Hệ Thống Đăng Ký Tín Chỉ</title>

    <link rel="shortcut icon" href="${pageContext.request.contextPath}/vendors/images/apollo.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/core/libs.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/hope-ui.min.css?v=4.0.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/custom.min.css?v=4.0.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets_user/css/dark.min.css">

    <style>
        .login-background {
            background: linear-gradient(135deg, #3a57e8 0%, #08113c 100%);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .auth-logo {
            max-height: 50px;
            width: auto;
        }
    </style>
</head>

<body class="body-bg landing-pages" data-bs-spy="scroll" data-bs-target="#elements-section" data-bs-offset="0" tabindex="0">

    <div class="wrapper">
        <section class="login-content">
            <div class="row m-0 align-items-center bg-white vh-100">

                <div class="col-md-6">
                    <div class="row justify-content-center">
                        <div class="col-md-10">
                            <div class="card card-transparent shadow-none d-flex justify-content-center mb-0 auth-card">
                                <div class="card-body">
                                    <h2 class="mb-2 text-center text-md-start font-weight-bold">Đăng Nhập</h2>
                                    <p class="text-center text-md-start text-secondary mb-4">Chào mừng bạn quay trở lại. Vui lòng đăng nhập để tiếp tục.</p>


                                    <form method="POST" action="${pageContext.request.contextPath}/login">
                                        <div class="row">
                                            <div class="col-lg-12">
                                                <div class="form-group mb-3">
                                                    <label for="username" class="form-label">Tên đăng nhập</label>
                                                    <input type="text" class="form-control" id="username" name="username" 
                                                           placeholder="Nhập tài khoản học viên / giáo viên" required 
                                                           value="${username}">
                                                </div>
                                            </div>
                                            <div class="col-lg-12">
                                                <div class="form-group mb-3">
                                                    <label for="password" class="form-label">Mật khẩu</label>
                                                    <input type="password" class="form-control" id="password" name="password" 
                                                           placeholder="Nhập mật khẩu" required>
                                                </div>
                                            </div>
                                            <div class="col-lg-12 d-flex justify-content-between mb-4">
                                                <div class="form-check mb-3">
                                                    <input type="checkbox" class="form-check-input" id="customCheck1" name="rememberMe">
                                                    <label class="form-check-label" for="customCheck1">Ghi nhớ đăng nhập</label>
                                                </div>
                                                <a href="forgot_pass.jsp" class="text-primary">Quên mật khẩu?</a>
                                            </div>
                                        </div>
                                        <div class="d-flex justify-content-center justify-content-md-start">
                                            <button type="submit" class="btn btn-primary px-5 py-2">Đăng Nhập</button>
                                        </div>
                                    </form>

                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-6 d-md-block d-none p-0 vh-100 login-background overflow-hidden position-relative">
                    <div class="text-center p-5 text-white target-blend">
                        <h3 class="text-white mb-2 font-weight-bold">Hệ Thống Quản Lý Đăng Ký Tín Chỉ</h3>
                        <p class="text-white-50 long-paragraph">Khởi đầu tương lai vững chắc với nền tảng tri thức toàn diện.</p>
                    </div>
                    <div class="position-absolute" style="top: -100px; right: -100px; width: 300px; height: 300px; border-radius: 50%; background: rgba(255,255,255,0.03);"></div>
                    <div class="position-absolute" style="bottom: -50px; left: -50px; width: 200px; height: 200px; border-radius: 50%; background: rgba(255,255,255,0.05);"></div>
                </div>

            </div>
        </section>
    </div>

    <script src="${pageContext.request.contextPath}/assets_user/js/core/libs.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets_user/js/core/external.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets_user/js/plugins/setting.js"></script>
    <script src="${pageContext.request.contextPath}/assets_user/js/hope-ui.js" defer></script>
</body>

</html>