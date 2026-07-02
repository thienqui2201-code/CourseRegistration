<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="left-side-bar">
    <div class="brand-logo">
        <div class="close-sidebar" data-toggle="left-sidebar-close">
            <i class="ion-close-round"></i>
        </div>
    </div>
    <div class="menu-block customscroll">
        <div class="sidebar-menu">
            <ul id="accordion-menu">
                <li>
                    <a href="${pageContext.request.contextPath}/student/dashboard" class="dropdown-toggle no-arrow">
                        <span class="micon bi bi-house-door"></span>
                        <span class="mtext">Dashboard</span>
                    </a>
                </li>
                
                <li>
                    <a href="${pageContext.request.contextPath}/student/schedules" class="dropdown-toggle no-arrow">
                        <span class="micon bi bi-calendar3"></span>
                        <span class="mtext">Thời khoá biểu</span>
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/student/registration" class="dropdown-toggle no-arrow">
                        <span class="micon bi bi-journal-check"></span>
                        <span class="mtext">Đăng ký học</span>
                    </a>
                </li>
            </ul>
        </div>
    </div>
</div>