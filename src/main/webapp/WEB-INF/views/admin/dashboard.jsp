<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- CSS Vendors -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/vendors/styles/core.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/vendors/styles/icon-font.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/vendors/styles/style.css">

    <style>
        .card-box {
            border-radius: 12px;
        }
        canvas {
            min-height: 300px;
        }
    </style>
</head>
<body>

    <!-- Layout Components -->
    <jsp:include page="../fragments/header_admin.jsp"/>
    <jsp:include page="../fragments/right_admin.jsp"/>
    <jsp:include page="../fragments/left_admin.jsp"/>

    <div class="mobile-menu-overlay"></div>

    <div class="main-container">
        <div class="xs-pd-20-10 pd-ltr-20">

            <!-- Page Title -->
            <div class="title pb-20">
                <h2 class="h3 mb-0">Hệ Thống Quản Lý Đăng Ký Tín Chỉ</h2>
            </div>

            <!-- Widgets Row -->
            <div class="row pb-10">
                <div class="col-xl-3 col-lg-3 col-md-6 mb-20">
                    <div class="card-box height-100-p widget-style3">
                        <div class="d-flex flex-wrap">
                            <div class="widget-data">
                                <div class="weight-700 font-24 text-primary">88.5%</div>
                                <div class="font-14 text-secondary weight-500">Tỷ lệ hoàn thành ĐK</div>
                            </div>
                            <div class="widget-icon">
                                <div class="icon" data-color="#007bff">
                                    <i class="icon-copy dw dw-checked"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-lg-3 col-md-6 mb-20">
                    <div class="card-box height-100-p widget-style3">
                        <div class="d-flex flex-wrap">
                            <div class="widget-data">
                                <div class="weight-700 font-24 text-danger">14</div>
                                <div class="font-14 text-secondary">Đơn hoãn/hủy chờ duyệt</div>
                            </div>
                            <div class="widget-icon">
                                <div class="icon" data-color="#ff5b5b">
                                    <i class="icon-copy dw dw-edit-file"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-lg-3 col-md-6 mb-20">
                    <div class="card-box height-100-p widget-style3">
                        <div class="d-flex flex-wrap">
                            <div class="widget-data">
                                <div class="weight-700 font-24 text-warning">18.2</div>
                                <div class="font-14 text-secondary">Tín chỉ TB / Sinh viên</div>
                            </div>
                            <div class="widget-icon">
                                <div class="icon" data-color="#f0ad4e">
                                    <i class="icon-copy dw dw-star"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-lg-3 col-md-6 mb-20">
                    <div class="card-box height-100-p widget-style3">
                        <div class="d-flex flex-wrap">
                            <div class="widget-data">
                                <div class="weight-700 font-24 text-success">120</div>
                                <div class="font-14 text-secondary">Lớp học phần mở mới</div>
                            </div>
                            <div class="widget-icon">
                                <div class="icon" data-color="#28a745">
                                    <i class="icon-copy dw dw-book"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-xl-6 mb-30">
                    <div class="card-box">
                        <div class="pd-20">
                            <h4 class="text-blue">Lượt Đăng Ký Theo Ngày (Tuần Đăng Ký)</h4>
                        </div>
                        <div class="pb-20">
                            <canvas id="registrationChart"></canvas>
                        </div>
                    </div>
                </div>

                <div class="col-xl-6 mb-30">
                    <div class="card-box">
                        <div class="pd-20">
                            <h4 class="text-success">Số Lượng Sinh Viên Đăng Ký Theo Khoa</h4>
                        </div>
                        <div class="pb-20">
                            <canvas id="departmentChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- JS Scripts -->
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/core.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/script.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/process.js"></script>
    <script src="${pageContext.request.contextPath}/assets/vendors/scripts/layout-settings.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <!-- Chart Logic -->
    <script>
        // Biểu đồ lượt đăng ký theo ngày
        new Chart(document.getElementById("registrationChart"), {
            type: "bar",
            data: {
                labels: ["Thứ 2", "Thứ 3", "Thứ 4", "Thứ 5", "Thứ 6", "Thứ 7"],
                datasets: [
                    {
                        label: "Thành công",
                        data: [450, 620, 310, 180, 90, 45],
                        backgroundColor: "#28a745",
                        borderRadius: 6
                    },
                    {
                        label: "Bị lỗi/Hủy",
                        data: [45, 32, 15, 8, 2, 5],
                        backgroundColor: "#ff5b5b",
                        borderRadius: 6
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false
            }
        });

        // Biểu đồ đăng ký theo khoa
        new Chart(document.getElementById("departmentChart"), {
            type: "bar",
            data: {
                labels: ["Công nghệ thông tin", "Kinh tế số", "Ngoại ngữ", "Cơ khí"],
                datasets: [
                    {
                        label: "Số SV đăng ký",
                        data: [850, 720, 430, 310],
                        backgroundColor: "rgba(0, 123, 255, 0.8)",
                        borderRadius: 6
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });
    </script>
</body>
</html>