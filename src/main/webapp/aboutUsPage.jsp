<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giới thiệu - Space E-Learning</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="${pageContext.request.contextPath}/assets/css/aboutUsPage.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/header.css" />
    
</head>
<body>
<jsp:include page="/layout/header.jsp" /> 

    <div class="about-page">
        <header class="hero">
            <div class="container d-flex flex-column align-items-center text-center">
                <img src="${pageContext.request.contextPath}/images/Purple_Planet_Logo.png" alt="Logo" class="hero-logo mb-3" />
                <h1 class="hero-title">
                    <i class="bi bi-info-circle-fill me-2"></i>Giới thiệu về Space E-Learning
                </h1>
                <p class="hero-sub">
                    Nền tảng học Java bài bản – thực chiến – bám sát doanh nghiệp.
                </p>
            </div>
        </header>

        <main class="container py-5">
            <div class="row justify-content-center">
                <div class="col-lg-10 col-xl-9">
                    <section class="card-section">
                        <h2 class="section-title text-success">
                            <i class="bi bi-stars me-2"></i>Chúng tôi là ai?
                        </h2>
                        <p class="lead m-0">
                            Space E-Learning là nền tảng học lập trình Java bài bản, định
                            hướng thực chiến và bám sát nhu cầu tuyển dụng tại Việt Nam cũng
                            như quốc tế. Chúng tôi tin rằng để trở thành lập trình viên giỏi,
                            ngoài kiến thức vững chắc còn cần trải nghiệm thực tế và tư duy
                            phát triển liên tục.
                        </p>
                    </section>

                    <section class="card-section">
                        <h2 class="section-title text-success">
                            <i class="bi bi-eye-fill me-2"></i>Tầm nhìn
                        </h2>
                        <p class="m-0">
                            Xây dựng cộng đồng lập trình Java Việt Nam lớn mạnh, nơi mọi học
                            viên có thể bắt đầu sự nghiệp vững chắc và vươn ra quốc tế.
                        </p>
                    </section>

                    <section class="card-section">
                        <h2 class="section-title text-danger">
                            <i class="bi bi-bullseye me-2"></i>Sứ mệnh
                        </h2>
                        <p class="m-0">
                            Mỗi học viên khi tham gia các khoá học tại Space E-Learning đều
                            được trang bị đủ năng lực để tham gia ngay vào dự án thực tế.
                            Chúng tôi cung cấp lộ trình rõ ràng, nội dung sát nhu cầu doanh
                            nghiệp và đồng hành dài hạn trên con đường phát triển sự nghiệp.
                        </p>
                    </section>

                    <section class="card-section">
                        <h2 class="section-title text-warning">
                            <i class="bi bi-lightbulb me-2"></i>Giá trị cốt lõi
                        </h2>
                        <ul class="list-group list-group-flush values">
                            <li class="list-group-item">
                                <i class="bi bi-check-circle-fill text-success me-2"></i>
                                <b>Chất lượng:</b> Nội dung bám dự án thực tế hiện nay.
                            </li>
                            <li class="list-group-item">
                                <i class="bi bi-check-circle-fill text-success me-2"></i>
                                <b>Công nghệ:</b> Cập nhật công nghệ mới, sẵn sàng nhiều loại
                                hình dự án.
                            </li>
                            <li class="list-group-item">
                                <i class="bi bi-check-circle-fill text-success me-2"></i>
                                <b>Thực tế:</b> Tập trung thứ “làm được việc”, không lan man hàn
                                lâm.
                            </li>
                            <li class="list-group-item">
                                <i class="bi bi-check-circle-fill text-success me-2"></i>
                                <b>Đồng hành:</b> Hỗ trợ xuyên suốt quá trình học.
                            </li>
                            <li class="list-group-item">
                                <i class="bi bi-check-circle-fill text-success me-2"></i>
                                <b>Tận tâm:</b> Phản hồi nhanh, thân thiện – giúp bạn “bứt tốc”.
                            </li>
                            <li class="list-group-item">
                                <i class="bi bi-check-circle-fill text-success me-2"></i>
                                <b>Cộng đồng:</b> Gắn kết – chia sẻ – cùng phát triển.
                            </li>
                        </ul>
                    </section>

                    <section class="card-section">
                        <h2 class="section-title text-primary">
                            <i class="bi bi-people-fill me-2"></i>Cộng đồng học viên
                        </h2>
                        <p class="m-0">
                            Space E-Learning đã đồng hành cùng hàng ngàn học viên trong và
                            ngoài nước. Nhiều học viên đang làm việc tại các công ty như FPT,
                            Viettel, MISA, NAB, Vietcombank, VNPT... Học viên đạt mục tiêu đi
                            làm, tăng thu nhập, hoặc chinh phục cơ hội tại Nhật Bản, Canada,
                            Phần Lan,... Chúng tôi thường xuyên tổ chức học nhóm, livestream,
                            mentoring 1-1.
                        </p>
                    </section>

                    <section class="card-section">
                        <h2 class="section-title text-info">
                            <i class="bi bi-hand-thumbs-up-fill me-2"></i>Hợp tác doanh nghiệp
                        </h2>
                        <p class="m-0">
                            Chúng tôi hợp tác cùng doanh nghiệp để cập nhật yêu cầu kỹ năng,
                            xây dựng nội dung sát thực tế và kết nối cơ hội việc làm cho học
                            viên.
                        </p>
                    </section>

                    <section class="cta card-section text-center">
                        <h2 class="h4 fw-bold mb-3 text-danger">
                            <i class="bi bi-rocket-takeoff-fill me-2"></i>Tham gia cùng chúng
                            tôi
                        </h2>
                        <p class="mb-3">
                            Nếu bạn muốn một lộ trình Java bài bản, thực tế và có cộng đồng
                            đồng hành – Space E-Learning là nơi dành cho bạn!
                        </p>
                        <%-- Replace router-link with standard <a> tag --%>
                        <a href="${pageContext.request.contextPath}/signup" class="btn btn-success fw-semibold px-4" title="Đăng ký thành viên">
                            <i class="bi bi-person-add me-1"></i> Đăng ký tài khoản
                        </a>
                    </section>
                </div>
            </div>
        </main>
    </div>

<jsp:include page="/layout/footer.jsp" /> 


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>