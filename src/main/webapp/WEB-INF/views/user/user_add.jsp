<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="zh">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>新增用户</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/bootstrap/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/font-awesome.min.css">
    <style>
        :root {
            /* 主色调 - 统一为主页的蓝色系 */
            --primary-color: #007bff;
            --primary-color-light: #0056b3;
            --primary-color-dark: #004085;
            --primary-color-alpha: rgba(0, 123, 255, 0.1);
            
            /* 辅助色 - 优化为更和谐的配色方案 */
            --secondary-color: #64748b;
            --success-color: #10b981;
            --warning-color: #f59e0b;
            --danger-color: #ef4444;
            --info-color: #3b82f6;
            
            /* 中性色 - 优化灰度层次 */
            --light-color: #f8fafc;
            --dark-color: #1e293b;
            --gray-100: #f1f5f9;
            --gray-200: #e2e8f0;
            --gray-300: #cbd5e1;
            --gray-400: #94a3b8;
            --gray-500: #64748b;
            --gray-600: #475569;
            --gray-700: #334155;
            --gray-800: #1e293b;
            --gray-900: #0f172a;
            
            /* 文本颜色 - 优化对比度 */
            --text-primary: #0f172a;
            --text-secondary: #64748b;
            --text-muted: #94a3b8;
            
            /* 背景颜色 - 统一为主页的渐变效果 */
            --bg-gradient-start: #667eea;
            --bg-gradient-end: #764ba2;
            --card-bg: #ffffff;
            
            /* 阴影 */
            --shadow-sm: 0 2px 4px rgba(0, 0, 0, 0.05);
            --shadow-md: 0 4px 12px rgba(0, 0, 0, 0.08);
            --shadow-lg: 0 10px 40px rgba(0, 0, 0, 0.12);
            --shadow-xl: 0 20px 60px rgba(0, 0, 0, 0.15);
            
            /* 过渡效果 */
            --transition-fast: all 0.2s ease;
            --transition-base: all 0.3s ease;
            --transition-slow: all 0.5s ease;
            
            /* 圆角 */
            --border-radius-sm: 8px;
            --border-radius-md: 12px;
            --border-radius-lg: 16px;
            --border-radius-xl: 20px;
            --border-radius-full: 50px;
            
            /* 间距 */
            --spacing-xs: 4px;
            --spacing-sm: 8px;
            --spacing-md: 16px;
            --spacing-lg: 24px;
            --spacing-xl: 32px;
            --spacing-xxl: 48px;
        }
        body {
            background: linear-gradient(135deg, var(--bg-gradient-start) 0%, var(--bg-gradient-end) 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: var(--spacing-lg) 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: var(--text-primary);
        }
        .form-card {
            max-width: 600px;
            margin: auto;
            background: var(--card-bg);
            border-radius: var(--border-radius-xl);
            box-shadow: var(--shadow-xl);
            padding: var(--spacing-xxl) var(--spacing-xl);
            border: 1px solid rgba(255, 255, 255, 0.18);
            backdrop-filter: blur(15px);
        }
        .form-floating > label {
            color: var(--text-secondary);
            font-weight: 500;
            transition: var(--transition-fast);
        }
        
        .form-floating > .form-control:focus ~ label,
        .form-floating > .form-control:not(:placeholder-shown) ~ label {
            color: var(--primary-color);
            font-weight: 600;
        }
        .form-control,
        .form-select {
            border: 1px solid var(--gray-300);
            border-radius: var(--border-radius-md);
            padding: 0.75rem 1rem;
            transition: var(--transition-base);
            background-color: white;
            font-size: 1rem;
            font-weight: 400;
            letter-spacing: 0.3px;
        }
        
        .form-control:focus,
        .form-select:focus {
            border-color: var(--primary-color-light);
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
            background-color: white;
        }
        
        /* 禁用的输入框样式 */
        .form-control:disabled {
            background-color: var(--gray-200);
            border-color: var(--gray-400);
            color: var(--text-muted);
            opacity: 0.8;
        }
        /* 错误状态样式 - 统一为主页风格 */
        .is-invalid {
            border-color: var(--danger-color);
        }
        
        .is-invalid:focus {
            border-color: var(--danger-color);
            box-shadow: 0 0 0 0.3rem rgba(239, 68, 68, 0.1), 0 8px 25px rgba(239, 68, 68, 0.2);
        }
        
        /* 错误反馈样式 - 增强视觉效果 */
        .invalid-feedback {
            font-size: 0.875rem;
            color: var(--danger-color);
            margin-top: var(--spacing-xs);
            animation: fadeIn 0.3s ease-out;
        }
        
        /* 按钮基础样式 - 统一为主页风格 */
        .btn {
            padding: 0.875rem 2rem;
            font-weight: 600;
            font-size: 1rem;
            letter-spacing: 0.3px;
            border-radius: var(--border-radius-full);
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
        
        /* 主按钮样式 - 统一为主页风格 */
        .btn-primary {
            background-color: var(--primary-color);
            color: white;
            border: none;
        }
        
        .btn-primary:hover {
            background-color: var(--primary-color-light);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.3);
        }
        
        /* 次要按钮样式 - 统一为主页风格 */
        .btn-secondary {
            background-color: var(--secondary-color);
            color: white;
            border: none;
        }
        
        .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(108, 117, 125, 0.3);
        }
        
        /* 轮廓按钮样式 - 统一为主页风格 */
        .btn-outline-dark {
            border: 2px solid var(--dark-color);
            color: var(--dark-color);
            background-color: transparent;
        }
        
        .btn-outline-dark:hover {
            background-color: var(--dark-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(52, 58, 64, 0.3);
        }
        
        /* 按钮点击效果 - 统一为主页风格 */
        .btn:active {
            transform: translateY(0) !important;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2) !important;
        }
        
        /* 按钮聚焦效果 - 统一为主页风格 */
        .btn:focus {
            outline: none;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
        }
        .form-text {
            font-size: 0.875rem;
            color: var(--text-muted);
            margin-top: var(--spacing-xs);
            line-height: 1.4;
        }
        
        .form-text.text-success {
            color: var(--success-color);
            margin-top: var(--spacing-xs);
        }
        
        /* 标题样式 - 增强视觉冲击力 */
        h3.text-primary {
            font-size: 2.25rem;
            font-weight: 800;
            margin-bottom: var(--spacing-xxl);
            text-shadow: 0 2px 8px rgba(79, 70, 229, 0.15);
            letter-spacing: -0.5px;
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-color-dark) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        /* 表单标签样式 - 优化视觉层次 */
        .form-label {
            font-weight: 600;
            font-size: 1rem;
            color: var(--text-primary);
            margin-bottom: var(--spacing-xs);
            letter-spacing: 0.3px;
        }
        
        /* 表单间距优化 - 增强呼吸感 */
        .form-floating {
            margin-bottom: var(--spacing-xl);
        }
        
        .mb-3 {
            margin-bottom: var(--spacing-xl) !important;
        }
        
        /* 按钮区域布局 - 优化间距 */
        .d-grid.gap-2.d-md-flex.justify-content-md-end {
            gap: var(--spacing-lg) !important;
            margin-top: var(--spacing-xxl);
        }
        
        /* 容器布局优化 */
        .container {
            max-width: 100%;
            padding: 0 var(--spacing-lg);
        }
        
        /* 页面加载动画 */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }
        
        /* 卡片动画 */
        .form-card {
            animation: fadeInUp 0.8s ease-out forwards;
            opacity: 0;
        }
        
        /* 表单元素动画 */
        .form-floating,
        .mb-3 {
            animation: fadeIn 0.5s ease-out forwards;
            opacity: 0;
        }
        
        /* 延迟动画，使表单元素依次出现 */
        .form-floating:nth-child(1),
        .mb-3:nth-child(1) {
            animation-delay: 0.2s;
        }
        
        .form-floating:nth-child(2),
        .mb-3:nth-child(2) {
            animation-delay: 0.4s;
        }
        
        .form-floating:nth-child(3),
        .mb-3:nth-child(3) {
            animation-delay: 0.6s;
        }
        
        .form-floating:nth-child(4),
        .mb-3:nth-child(4) {
            animation-delay: 0.8s;
        }
        
        .form-floating:nth-child(5),
        .mb-3:nth-child(5) {
            animation-delay: 1s;
        }
        
        /* 按钮区域动画 */
        .d-grid.gap-2.d-md-flex.justify-content-md-end {
            animation: fadeInUp 0.8s ease-out forwards 1.2s;
            opacity: 0;
        }
        
        /* 平滑滚动 */
        html {
            scroll-behavior: smooth;
        }

        /* 响应式设计 - 优化平板体验 */
        @media (max-width: 768px) {
            .form-card {
                padding: var(--spacing-xl) var(--spacing-lg);
                margin: var(--spacing-md);
                border-radius: var(--border-radius-lg);
            }
            
            body {
                padding: var(--spacing-md) 0;
                align-items: flex-start;
            }
            
            .btn {
                width: 100%;
                margin-bottom: var(--spacing-sm);
                padding: 0.75rem 1.5rem;
                font-size: 0.9375rem;
            }
            
            .d-grid.gap-2.d-md-flex.justify-content-md-end {
                flex-direction: column;
                gap: var(--spacing-md) !important;
                margin-top: var(--spacing-xl);
            }
            
            /* 调整按钮顺序，提交按钮放在最上面 */
            .d-grid.gap-2.d-md-flex.justify-content-md-end button:first-child {
                order: 1;
            }
            
            .d-grid.gap-2.d-md-flex.justify-content-md-end button:nth-child(2) {
                order: 2;
            }
            
            .d-grid.gap-2.d-md-flex.justify-content-md-end button:last-child {
                order: 3;
            }
            
            /* 调整标题大小 */
            h3.text-primary {
                font-size: 2rem;
                margin-bottom: var(--spacing-xl);
            }
        }
        
        /* 小屏手机优化 */
        @media (max-width: 480px) {
            .form-card {
                padding: var(--spacing-lg);
                margin: var(--spacing-sm);
            }
            
            .form-control,
            .form-select {
                padding: 0.625rem 0.875rem;
                font-size: 0.9375rem;
            }
            
            .btn {
                padding: 0.75rem 1.5rem;
                font-size: 0.9375rem;
            }
            
            h3.text-primary {
                font-size: 1.5rem;
            }
        }
        
        /* 密码可见性切换图标样式 */
        .password-container {
            position: relative;
        }
        
        .password-toggle {
            position: absolute;
            right: 1rem;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: var(--text-secondary);
            font-size: 1.25rem;
            padding: 0.25rem;
            border: none;
            background: none;
            z-index: 10;
            transition: var(--transition-fast);
        }
        
        .password-toggle:hover {
            color: var(--primary-color);
        }
        
        .password-toggle:focus {
            outline: none;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
            border-radius: var(--border-radius-sm);
        }
        
        /* 为密码输入框添加右侧内边距，避免文字被图标遮挡 */
        .form-control.password-input {
            padding-right: 3rem;
        }
    </style>
    <script src="${pageContext.request.contextPath}/resources/js/jquery-3.6.0.js"></script>
    <script src="${pageContext.request.contextPath}/resources/js/bootstrap/bootstrap.bundle.js"></script>
</head>
<body>
<div class="container">
    <div class="card form-card">
        <h3 class="text-center mb-4 text-primary"><i class="fa fa-user-plus me-2"></i>新增用户</h3>
        <form action="/user/add" method="post" class="needs-validation" novalidate>

            <div class="form-floating mb-3">
                <input type="text" class="form-control" id="account" name="account" required>
                <label for="account">账号 <i class="fa fa-user"></i></label>
                <div class="invalid-feedback">账号格式不正确</div>
            </div>

            <div class="form-floating mb-3 password-container">
                <input type="password" class="form-control password-input" id="password" name="password" placeholder="密码">
                <label for="password">密码 <i class="fa fa-lock"></i></label>
                <button type="button" class="password-toggle" id="password-toggle" aria-label="切换密码可见性" aria-pressed="false" onclick="togglePasswordVisibility('password')">
                    <i class="fa fa-eye-slash"></i>
                </button>
                <div class="invalid-feedback">密码8-16位字母数字下划线</div>
            </div>

            <div class="form-floating mb-3">
                <input type="text" class="form-control" id="name" name="name" required>
                <label for="name">姓名</label>
                <div class="invalid-feedback">姓名必填</div>
            </div>

            <div class="form-floating mb-3">
                <select class="form-select" id="sex" name="sex" required>
                    <option value="">请选择</option>
                    <option value="男">男</option>
                    <option value="女">女</option>
                </select>
                <label for="sex">性别</label>
                <div class="invalid-feedback">性别必选</div>
            </div>

            <div class="form-floating mb-3">
                <input type="date" class="form-control" id="birthday" name="birthday">
                <label for="birthday">生日</label>
            </div>

            <div class="form-floating mb-3">
                <input type="text" class="form-control" id="idCard" name="idCard">
                <label for="idCard">身份证</label>
            </div>

            <div class="mb-3">
                <label for="parentId" class="form-label">父节点</label>
                <select class="form-select" id="parentId" name="parentId" ${param.lockParent == 'true' ? 'disabled' : ''}>
                    <option value="0">顶级节点（无父节点）</option>
                    <c:forEach items="${parentUsers}" var="user">
                        <option value="${user.id}" ${param.parentId eq user.id ? 'selected' : ''}>
                            ${user.name} (${user.account})
                        </option>
                    </c:forEach>
                </select>
                <c:if test="${param.parentId != null and param.parentId != '0' and param.lockParent == 'true'}">
                    <div class="form-text text-primary mt-1">
                        <i class="fa fa-lock me-1"></i>
                        当前父节点：<c:forEach items="${parentUsers}" var="user">
                            <c:if test="${user.id eq param.parentId}">${user.name} (${user.account})</c:if>
                        </c:forEach>
                    </div>
                </c:if>
            </div>

            <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                <button type="submit" class="btn btn-primary btn-lg me-md-2">提交</button>
                <button type="reset" class="btn btn-secondary btn-lg">重置</button>
                <button type="button" class="btn btn-outline-dark btn-lg ms-md-2" onclick="window.location.href='/user/list'">返回</button>
            </div>
        </form>
    </div>
</div>

<script>
    // 密码可见性切换功能
    function togglePasswordVisibility(elementId) {
        const passwordInput = document.getElementById(elementId);
        const toggleButton = document.getElementById(elementId + '-toggle');
        const icon = toggleButton.querySelector('i');
        
        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            icon.classList.remove('fa-eye-slash');
            icon.classList.add('fa-eye');
            toggleButton.setAttribute('aria-pressed', 'true');
            toggleButton.setAttribute('aria-label', '隐藏密码');
        } else {
            passwordInput.type = 'password';
            icon.classList.remove('fa-eye');
            icon.classList.add('fa-eye-slash');
            toggleButton.setAttribute('aria-pressed', 'false');
            toggleButton.setAttribute('aria-label', '显示密码');
        }
    }
</script>
</body>
</html>