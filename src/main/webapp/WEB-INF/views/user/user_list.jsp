<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="zh">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/bootstrap/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/font-awesome.min.css">
    <style>
        :root {
            --primary-color: #007bff;
            --secondary-color: #6c757d;
            --success-color: #28a745;
            --light-color: #f8f9fa;
            --dark-color: #343a40;
        }
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 30px 0;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: var(--dark-color);
        }
        .container { max-width: 1200px; }

        /* 搜索区 */
        .search-box {
            background: white;
            padding: 28px;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
            margin-bottom: 24px;
        }

        /* 树形容器 */
        .tree-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
            overflow: hidden;
            margin-bottom: 24px;
        }

        .tree-root { list-style: none; padding: 0; margin: 0; }
        .tree-child {
            list-style: none;
            padding-left: 50px;
            margin: 0;
            display: none;
        }

        .user-item {
            display: flex;
            align-items: center;
            padding: 14px 20px;
            border-bottom: 1px solid #eef2f7;
            transition: background 0.2s ease;
        }
        .user-item:hover {
            background: #f0f8ff;
        }
        .user-item:last-child { border-bottom: none; }

        /* 展开三角 */
        .toggle-icon {
            cursor: pointer;
            width: 30px;
            text-align: center;
            font-size: 16px;
            color: var(--primary-color);
            transition: transform 0.3s ease;
        }
        .toggle-icon.expanded { transform: rotate(90deg); }
        .empty-placeholder { width: 30px; display: inline-block; }

        /* 【关键修改1】纯色扁平圆形头像（去掉所有阴影） */
        .avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #e3f2fd;
            color: var(--primary-color);
            font-weight: bold;
            font-size: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 16px;
            flex-shrink: 0;
            box-shadow: none !important; /* 强制无阴影 */
        }
        .form-control:focus,
        .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
        }

        .user-content {
            flex: 1;
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .user-text {
            flex: 1;
            font-size: 15px;
            font-weight: 500;
            color: var(--dark-color);
        }
        .user-actions {
            display: flex;
            gap: 10px;
        }

        /* 分页区 */
        .page-box {
            background: white;
            padding: 20px;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
            text-align: center;
            font-size: 15px;
        }
        .page-box strong { color: var(--primary-color); font-weight: 600; }

        /* 【关键修改2】搜索区按钮美化布局 */
        .search-actions {
            display: flex;
            align-items: end;
            gap: 12px;
            flex-wrap: wrap;
        }
        .btn {
            padding: 0.875rem 2rem;
            font-weight: 600;
            border-radius: 50px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            min-width: 90px;
        }
        .btn-primary {
            background: var(--primary-color);
            border: none;
        }
        .btn-primary:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.3);
        }
        .btn-success {
            background: var(--success-color);
            border: none;
        }
        .btn-success:hover {
            background-color: #218838;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(40, 167, 69, 0.3);
        }
        .btn-danger {
            background: #dc3545;
            border: none;
        }
        .btn-danger:hover {
            background-color: #c82333;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(220, 53, 69, 0.3);
        }
        .btn-outline-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.2);
        }
        .btn-outline-secondary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(108, 117, 125, 0.2);
        }
        .btn-outline-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(40, 167, 69, 0.2);
        }
        .btn-outline-danger:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(220, 53, 69, 0.2);
        }

        @media (max-width: 768px) {
            .search-actions { justify-content: flex-start; }
            .user-item { flex-wrap: wrap; gap: 12px; }
            .user-actions { width: 100%; justify-content: flex-end; }
        }
    </style>

    <script src="${pageContext.request.contextPath}/resources/js/jquery-3.6.0.js"></script>
    <script src="${pageContext.request.contextPath}/resources/js/bootstrap/bootstrap.bundle.js"></script>
    <script>
        $(function() {
            // 树节点展开/折叠功能
            $('.toggle-icon').on('click', function() {
                $(this).toggleClass('expanded');
                $(this).closest('.user-item').next('.tree-child').slideToggle(300);
            });
        });
    </script>
</head>
<body>
<div class="container">

    <h2 class="mb-4 text-center text-primary"><i class="fa fa-users me-2"></i>用户管理</h2>

    <!-- 搜索区 -->
    <div class="search-box">
        <form action="/user/list" method="get">
            <div class="row g-3 align-items-end">
                <div class="col-md-3">
                    <label class="form-label">账号</label>
                    <input type="text" class="form-control" name="account" value="${account}" placeholder="请输入账号">
                </div>
                <div class="col-md-3">
                    <label class="form-label">姓名</label>
                    <input type="text" class="form-control" name="name" value="${name}" placeholder="请输入姓名">
                </div>
                <div class="col-md-2">
                    <label class="form-label">性别</label>
                    <select class="form-select" name="sex">
                        <option value="" ${sex == '' ? 'selected' : ''}>全部</option>
                        <option value="男" ${sex == '男' ? 'selected' : ''}>男</option>
                        <option value="女" ${sex == '女' ? 'selected' : ''}>女</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <div class="search-actions">
                        <input type="hidden" name="pageNum" value="1">
                        <button type="submit" class="btn btn-primary">查询</button>
                        <button type="reset" class="btn btn-outline-secondary">重置</button>
                        <a href="/user/toAdd?parentId=0" class="btn btn-success">新增顶级用户</a>
                        <button type="button" class="btn btn-danger" onclick="if(confirm('确认删除选中的用户吗？')) document.getElementById('batchDeleteForm').submit()">批量删除</button>
                    </div>
                </div>
            </div>
        </form>
        <!-- 批量删除表单 -->
        <form id="batchDeleteForm" action="/user/batchDelete" method="post">
        </form>
    </div>

    <!-- 树形列表 -->
    <div class="tree-container">
        <ul class="tree-root">
            <c:forEach items="${users}" var="user">
                <li class="user-item">
                    <c:choose>
                        <c:when test="${fn:length(user.children) > 0}">
                            <i class="toggle-icon fa fa-caret-right" data-id="${user.id}"></i>
                        </c:when>
                        <c:otherwise>
                            <span class="empty-placeholder"></span>
                        </c:otherwise>
                    </c:choose>
                    <div class="avatar">${fn:substring(user.name, 0, 1).toUpperCase()}</div>
                    <div class="user-content">
                        <input type="checkbox" class="form-check-input userCheckbox" value="${user.id}" name="ids" form="batchDeleteForm">
                        <span class="user-text">${user.account} - ${user.name} (${user.sex})</span>
                        <div class="user-actions">
                            <a href="/user/toAdd?parentId=${user.id}&lockParent=true" class="btn btn-sm btn-outline-success">新增子级</a>
                            <a href="/user/toEdit/${user.id}" class="btn btn-sm btn-outline-primary">编辑</a>
                            <a href="/user/delete/${user.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('确认删除该用户吗？删除后不可恢复！')">删除</a>
                        </div>
                    </div>
                    <%----%>
                    <c:if test="${fn:length(user.children) > 0}">
                        <%--第二子节点--%>
                        <ul class="tree-child">
                            <%----%>
                            <c:forEach items="${user.children}" var="child">
                                <li class="user-item">
                                    <c:choose>
                                        <c:when test="${fn:length(child.children) > 0}">
                                            <i class="toggle-icon fa fa-caret-right" data-id="${child.id}"></i>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="empty-placeholder"></span>
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="avatar">${fn:substring(child.name, 0, 1).toUpperCase()}</div>
                                    <div class="user-content">
                                        <input type="checkbox" class="form-check-input userCheckbox" value="${child.id}" name="ids" form="batchDeleteForm">
                                        <span class="user-text">${child.account} - ${child.name} (${child.sex})</span>
                                        <div class="user-actions">
                                            <a href="/user/toAdd?parentId=${child.id}&lockParent=true" class="btn btn-sm btn-outline-success">新增子级</a>
                                            <a href="/user/toEdit/${child.id}" class="btn btn-sm btn-outline-primary">编辑</a>
                                            <a href="/user/delete/${child.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('确认删除该用户吗？删除后不可恢复！')">删除</a>
                                        </div>
                                    </div>
                                    <!-- 递归渲染子节点 -->
                                    <c:if test="${fn:length(child.children) > 0}">
                                        <ul class="tree-child">
                                            <c:forEach items="${child.children}" var="grandchild">
                                                <li class="user-item">
                                                    <span class="empty-placeholder"></span>
                                                    <div class="avatar">${fn:substring(grandchild.name, 0, 1).toUpperCase()}</div>
                                                    <div class="user-content">
                                                        <input type="checkbox" class="form-check-input userCheckbox" value="${grandchild.id}" name="ids" form="batchDeleteForm">
                                                        <span class="user-text">${grandchild.account} - ${grandchild.name} (${grandchild.sex})</span>
                                                        <div class="user-actions">
                                                            <a href="/user/toAdd?parentId=${grandchild.id}&lockParent=true" class="btn btn-sm btn-outline-success">新增子级</a>
                                                            <a href="/user/toEdit/${grandchild.id}" class="btn btn-sm btn-outline-primary">编辑</a>
                                                            <a href="/user/delete/${grandchild.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('确认删除该用户吗？删除后不可恢复！')">删除</a>
                                                        </div>
                                                    </div>
                                                </li>
                                            </c:forEach>
                                        </ul>
                                    </c:if>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:if>
                </li>
            </c:forEach>
            <c:if test="${empty users}">
                <li class="user-item text-center text-muted py-5">暂无数据</li>
            </c:if>
        </ul>
    </div>

    <!-- 分页区 -->
    <div class="page-box">
        当前第 <strong>${pageNum}</strong> 页，共 <strong>${totalPage}</strong> 页，总条数 <strong>${totalCount}</strong>
        <form action="/user/list" method="get" style="display: inline;">
            <input type="hidden" name="pageNum" value="${pageNum - 1}">
            <input type="hidden" name="account" value="${account}">
            <input type="hidden" name="name" value="${name}">
            <input type="hidden" name="sex" value="${sex}">
            <button type="submit" class="btn btn-outline-primary ms-3" ${pageNum == 1 ? 'disabled' : ''}>上一页</button>
        </form>
        <form action="/user/list" method="get" style="display: inline;">
            <input type="hidden" name="pageNum" value="${pageNum + 1}">
            <input type="hidden" name="account" value="${account}">
            <input type="hidden" name="name" value="${name}">
            <input type="hidden" name="sex" value="${sex}">
            <button type="submit" class="btn btn-outline-primary ms-2" ${pageNum == totalPage ? 'disabled' : ''}>下一页</button>
        </form>
    </div>
</div>
</body>
</html>