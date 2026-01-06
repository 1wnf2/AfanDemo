<%--

  User: yc
  Date: 2023-01-30
  Time: 15:09

--%>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="renderer" content="webkit">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta http-equiv="Expires" content="0">
    <meta http-equiv="pragram" content="no-cache">
    <meta http-equiv="cache-control" content="no-cache, must-revalidate">
    <title>首页</title>

    <!-- 引入本地 Bootstrap 核心 CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/bootstrap/bootstrap.min.css">
    <!-- 引入本地 Font Awesome 图标 CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/font-awesome.min.css">

    <style>
        /* 自定义样式 */
        :root {
            --primary-color: #007bff;
            --secondary-color: #6c757d;
            --success-color: #28a745;
            --light-color: #f8f9fa;
            --dark-color: #343a40;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: var(--dark-color);
        }

        /* 导航栏样式 */
        .navbar {
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
            transition: color 0.3s ease;
        }

        .navbar-nav .nav-link {
            font-weight: 500;
            padding: 0.75rem 1rem;
            transition: color 0.3s ease, background-color 0.3s ease;
        }

        .navbar-nav .nav-link:hover {
            color: var(--primary-color);
            background-color: rgba(0, 123, 255, 0.05);
            border-radius: 4px;
        }

        /* 英雄区域样式 */
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 8rem 0;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url('${pageContext.request.contextPath}/resources/images/hero-pattern.png') repeat;
            opacity: 0.1;
        }

        .hero-content {
            position: relative;
            z-index: 1;
        }

        .hero-content h1,
        .hero-content p,
        .hero-content .btn {
            opacity: 0;
            transform: translateY(30px);
        }

        .hero-content h1 {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .hero-content p {
            font-size: 1.25rem;
            margin-bottom: 2.5rem;
            opacity: 0.9;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        /* 按钮样式 */
        .btn {
            padding: 0.875rem 2rem;
            font-weight: 600;
            border-radius: 50px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .btn-primary {
            background-color: var(--primary-color);
            border: none;
        }

        .btn-primary:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.3);
        }

        .btn-outline-light {
            border-width: 2px;
        }

        .btn-outline-light:hover {
            background-color: rgba(255, 255, 255, 0.1);
            transform: translateY(-2px);
        }

        /* 功能模块样式 */
        .features-section {
            padding: 6rem 0;
            background-color: var(--light-color);
        }

        .section-title {
            text-align: center;
            margin-bottom: 4rem;
        }

        .section-title h2 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: var(--dark-color);
        }

        .section-title p {
            font-size: 1.125rem;
            color: var(--secondary-color);
            max-width: 600px;
            margin: 0 auto;
        }

        .feature-card {
            background-color: white;
            border-radius: 12px;
            padding: 2.5rem;
            text-align: center;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            height: 100%;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            font-size: 2rem;
            color: white;
            transition: all 0.3s ease;
        }

        .feature-card:hover .feature-icon {
            transform: scale(1.1) rotate(5deg);
        }

        .feature-card h3 {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: var(--dark-color);
        }

        .feature-card p {
            color: var(--secondary-color);
            line-height: 1.7;
        }

        /* 统计数据样式 */
        .stats-section {
            padding: 4rem 0;
            background-color: white;
        }

        .stat-item {
            text-align: center;
            padding: 2rem;
            transition: all 0.3s ease;
            opacity: 0;
            transform: translateY(30px);
        }

        .stat-item.animated {
            animation: fadeInUp 0.8s ease forwards;
        }

        .stat-item:hover {
            transform: translateY(-5px);
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 0.5rem;
            display: inline-block;
        }

        .stat-label {
            font-size: 1.125rem;
            color: var(--secondary-color);
            font-weight: 500;
        }

        /* 为不同的统计项添加交错动画延迟 */
        .stat-item:nth-child(1) {
            animation-delay: 0.1s;
        }

        .stat-item:nth-child(2) {
            animation-delay: 0.2s;
        }

        .stat-item:nth-child(3) {
            animation-delay: 0.3s;
        }

        .stat-item:nth-child(4) {
            animation-delay: 0.4s;
        }

        /* 页脚样式 */
        footer {
            background-color: var(--dark-color);
            color: white;
            padding: 4rem 0 2rem;
        }

        .footer-content {
            margin-bottom: 2rem;
        }

        .footer-content h3 {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            color: white;
        }

        .footer-content p,
        .footer-content a {
            color: rgba(255, 255, 255, 0.7);
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-content a:hover {
            color: white;
        }

        .footer-content ul {
            list-style: none;
            padding: 0;
        }

        .footer-content ul li {
            margin-bottom: 0.75rem;
        }

        .footer-content ul li i {
            margin-right: 0.5rem;
            color: var(--primary-color);
        }

        .social-links a {
            display: inline-block;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
            text-align: center;
            line-height: 40px;
            margin-right: 0.5rem;
            margin-bottom: 0.5rem;
            transition: all 0.3s ease;
        }

        .social-links a:hover {
            background-color: var(--primary-color);
            transform: translateY(-2px);
        }

        .footer-bottom {
            text-align: center;
            padding-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: rgba(255, 255, 255, 0.5);
        }

        /* 动画效果 */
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

        @keyframes fadeInLeft {
            from {
                opacity: 0;
                transform: translateX(-30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes fadeInRight {
            from {
                opacity: 0;
                transform: translateX(30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes bounceIn {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-30px);
            }
            60% {
                transform: translateY(-15px);
            }
        }

        @keyframes pulse {
            0% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.05);
            }
            100% {
                transform: scale(1);
            }
        }

        @keyframes countUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .hero-content h1 {
                font-size: 2.5rem;
            }

            .section-title h2 {
                font-size: 2rem;
            }

            .stat-number {
                font-size: 2.5rem;
            }
        }

        /* 滚动效果 */
        .scroll-top {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.3);
            transition: all 0.3s ease;
            opacity: 0;
            visibility: hidden;
            z-index: 1000;
        }

        .scroll-top.show {
            opacity: 1;
            visibility: visible;
        }

        .scroll-top:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-expand-lg navbar-light bg-white fixed-top">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="fa fa-cube mr-2"></i>AfanDemo
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item active">
                        <a class="nav-link" href="#">首页 <span class="sr-only">(current)</span></a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#features">功能</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#stats">统计</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/user/list">用户管理</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#contact">联系我们</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 英雄区域 -->
    <section class="hero-section">
        <div class="container">
            <div class="hero-content">
                <h1>欢迎来到 AfanDemo</h1>
                <p>一个现代化的用户管理系统，提供高效、便捷的用户管理解决方案。使用本地组件库构建，确保安全稳定的运行环境。</p>
                <div class="d-flex justify-content-center gap-3">
                    <a href="/user/list" class="btn btn-primary">立即开始</a>
                    <a href="#features" class="btn btn-outline-light">了解更多</a>
                </div>
            </div>
        </div>
    </section>

    <!-- 功能模块 -->
    <section id="features" class="features-section">
        <div class="container">
            <div class="section-title">
                <h2>核心功能</h2>
                <p>我们提供一系列强大的功能，帮助您高效管理用户数据</p>
            </div>
            <div class="row">
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fa fa-users"></i>
                        </div>
                        <h3>用户管理</h3>
                        <p>完整的用户生命周期管理，包括添加、编辑、删除和查询用户信息，支持树形结构展示。</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fa fa-shield"></i>
                        </div>
                        <h3>安全保障</h3>
                        <p>采用本地组件库，确保数据安全传输和存储，提供完善的权限控制机制。</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fa fa-mobile"></i>
                        </div>
                        <h3>响应式设计</h3>
                        <p>适配各种设备屏幕，从桌面端到移动端都能提供良好的用户体验。</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 统计数据 -->
    <section id="stats" class="stats-section">
        <div class="container">
            <div class="row">
                <div class="col-md-3">
                    <div class="stat-item">
                        <div class="stat-number">1000+</div>
                        <div class="stat-label">用户数量</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-item">
                        <div class="stat-number">24/7</div>
                        <div class="stat-label">持续运行</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-item">
                        <div class="stat-number">99.9%</div>
                        <div class="stat-label">系统可用性</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-item">
                        <div class="stat-number">50+</div>
                        <div class="stat-label">功能模块</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 页脚 -->
    <footer id="contact">
        <div class="container">
            <div class="row">
                <div class="col-md-4">
                    <div class="footer-content">
                        <h3>AfanDemo</h3>
                        <p>一个现代化的用户管理系统，使用本地组件库构建，确保安全稳定的运行环境。</p>
                        <div class="social-links">
                            <a href="#"><i class="fa fa-weibo"></i></a>
                            <a href="#"><i class="fa fa-wechat"></i></a>
                            <a href="#"><i class="fa fa-github"></i></a>
                            <a href="#"><i class="fa fa-twitter"></i></a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="footer-content">
                        <h3>快速链接</h3>
                        <ul>
                            <li><a href="#"><i class="fa fa-angle-right"></i> 首页</a></li>
                            <li><a href="/user/list"><i class="fa fa-angle-right"></i> 用户管理</a></li>
                            <li><a href="#features"><i class="fa fa-angle-right"></i> 功能介绍</a></li>
                            <li><a href="#contact"><i class="fa fa-angle-right"></i> 联系我们</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="footer-content">
                        <h3>联系我们</h3>
                        <ul>
                            <li><i class="fa fa-map-marker"></i> 北京市通州区马驹桥</li>
                            <li><i class="fa fa-phone"></i>17332053121</li>
                            <li><i class="fa fa-envelope"></i>2820057851@qq.com</li>
                            <li><i class="fa fa-clock-o"></i> 周一至周五 9:00-18:00</li>
                        </ul>
                    </div>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 AfanDemo. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <!-- 回到顶部按钮 -->
    <div class="scroll-top">
        <i class="fa fa-arrow-up"></i>
    </div>

    <!-- 引入本地 jQuery -->
    <script src="${pageContext.request.contextPath}/resources/js/jquery-3.6.0.js"></script>
    <!-- 引入本地 Bootstrap JS -->
    <script src="${pageContext.request.contextPath}/resources/js/bootstrap/bootstrap.bundle.js"></script>

    <script>
        // 滚动效果
        $(window).scroll(function() {
            // 导航栏滚动效果
            if ($(this).scrollTop() > 100) {
                $('.navbar').addClass('shadow-lg');
            } else {
                $('.navbar').removeClass('shadow-lg');
            }

            // 回到顶部按钮显示/隐藏
            if ($(this).scrollTop() > 300) {
                $('.scroll-top').addClass('show');
            } else {
                $('.scroll-top').removeClass('show');
            }
        });

        // 回到顶部功能
        $('.scroll-top').click(function() {
            $('html, body').animate({scrollTop: 0}, 800);
            return false;
        });

        // 平滑滚动
        $('a[href^="#"]').on('click', function(e) {
            e.preventDefault();
            const target = $(this.getAttribute('href'));
            if (target.length) {
                $('html, body').stop().animate({
                    scrollTop: target.offset().top - 80
                }, 500);
            }
        });

        // 功能卡片动画
        $(window).on('scroll', function() {
            const scrollTop = $(window).scrollTop();
            const windowHeight = $(window).height();
            
            $('.feature-card').each(function() {
                const cardTop = $(this).offset().top;
                if (scrollTop + windowHeight > cardTop + 100) {
                    $(this).css('animation', 'fadeInUp 0.8s ease forwards');
                }
            });
        });

        // 统计数字计数动画
        function animateCounter(element, target, duration) {
            let start = 0;
            const increment = target / (duration / 16);
            const timer = setInterval(() => {
                start += increment;
                if (start >= target) {
                    element.text(target);
                    clearInterval(timer);
                } else {
                    element.text(Math.floor(start));
                }
            }, 16);
        }

        // 监听统计数据区域的滚动
        $(window).on('scroll', function() {
            const statsSection = $('#stats');
            const statsTop = statsSection.offset().top;
            const statsHeight = statsSection.height();
            const scrollTop = $(window).scrollTop();
            const windowHeight = $(window).height();

            if (scrollTop + windowHeight > statsTop + 100 && !statsSection.hasClass('animated')) {
                statsSection.addClass('animated');
                
                // 为统计项添加动画类
                $('.stat-item').each(function(index) {
                    const item = $(this);
                    setTimeout(() => {
                        item.addClass('animated');
                    }, index * 100);
                });

                // 启动计数动画
                animateCounter($('.stat-number:eq(0)'), 1000, 2000);
                animateCounter($('.stat-number:eq(1)'), 24, 2000);
                // 百分比特殊处理
                setTimeout(() => {
                    $('.stat-number:eq(2)').text('99.9%');
                }, 1000);
                animateCounter($('.stat-number:eq(3)'), 50, 2000);
            }
        });

        // 导航栏点击事件
        $('.navbar-nav a').on('click', function() {
            if ($('.navbar-toggler').is(':visible')) {
                $('.navbar-toggler').click();
            }
        });

        // 添加鼠标悬停效果到按钮
        $('.btn').on('mouseenter', function() {
            $(this).css('transform', 'translateY(-3px)');
        }).on('mouseleave', function() {
            $(this).css('transform', 'translateY(0)');
        });

        // 为功能卡片添加脉冲动画效果
        $('.feature-card').on('mouseenter', function() {
            $(this).find('.feature-icon').css('animation', 'pulse 0.6s ease-in-out');
        }).on('mouseleave', function() {
            $(this).find('.feature-icon').css('animation', 'none');
        });

        // 页面加载完成后执行的动画
        $(document).ready(function() {
            // 导航栏淡入效果
            $('.navbar').css('animation', 'fadeInUp 0.8s ease forwards');
            
            // 英雄区域内容依次淡入
            $('.hero-content h1').css('animation', 'fadeInUp 0.8s ease 0.2s forwards');
            $('.hero-content p').css('animation', 'fadeInUp 0.8s ease 0.4s forwards');
            $('.hero-content .btn').css('animation', 'fadeInUp 0.8s ease 0.6s forwards');
        });
    </script>
</body>
</html>
