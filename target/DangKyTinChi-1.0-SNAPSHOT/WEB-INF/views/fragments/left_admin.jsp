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
                    <a href="${pageContext.request.contextPath}/admin" class="dropdown-toggle no-arrow">
                        <span class="micon bi bi-house-door"></span>
                        <span class="mtext">Dashboard</span>
                    </a>
                </li>

                <li class="dropdown">
                    <a href="javascript:;" class="dropdown-toggle">
                        <span class="micon bi bi-people-fill"></span>
                        <span class="mtext">Quản lý người dùng</span>
                    </a>
                    <ul class="submenu">
                        <li><a href="${pageContext.request.contextPath}/admin/users">Danh sách</a></li>
                        <li><a href="${pageContext.request.contextPath}/admin/users/create">Tạo mới</a></li>
                    </ul>
                </li>

                <li class="dropdown">
                    <a href="javascript:;" class="dropdown-toggle">
                        <span class="micon bi bi-book-fill"></span>
                        <span class="mtext">Quản lý môn học</span>
                    </a>
                    <ul class="submenu">
                        <li><a href="${pageContext.request.contextPath}/admin/subjects">Danh sách</a></li>
                        <li><a href="${pageContext.request.contextPath}/admin/subjects/create">Tạo mới</a></li>
                    </ul>
                </li>

                <li class="dropdown">
                    <a href="javascript:;" class="dropdown-toggle">
                        <span class="micon bi bi-calendar-week-fill"></span>
                        <span class="mtext">Quản lý đăng ký học</span>
                    </a>
                    <ul class="submenu">
                        <li><a href="${pageContext.request.contextPath}/admin/schedules">Lịch học</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</div>