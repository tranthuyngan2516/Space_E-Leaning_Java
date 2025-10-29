<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="text-light py-4 mt-5" style="background-color:rgb(26, 26, 26); position: static !important;">
  <div class="container">
    <div class="row gy-3">
      <div class="col-md-4">
        <h5 class="text-uppercase">Liên hệ</h5>
        <p class="mb-1">Email: space.platform@gmail.com</p>
        <p class="mb-1">Điện thoại: +84 123 456 789</p>
        <p class="mb-0">Zalo: +84 123 456 789</p>
      </div>

      <div class="col-md-4">
        <h5 class="text-uppercase">Liên kết nhanh</h5>
        <ul class="list-unstyled mb-0">
          <li><a href="${pageContext.request.contextPath}/aboutUsPage.jsp" class="text-light text-decoration-none">Giới thiệu</a></li>
          <li><a href="${pageContext.request.contextPath}/coursesPage.jsp" class="text-light text-decoration-none">Khoá học</a></li>
          <li><a href="${pageContext.request.contextPath}/contactPage.jsp" class="text-light text-decoration-none">Liên hệ</a></li>
        </ul>
      </div>

      <div class="col-md-4 text-md-end">
        <h5 class="text-uppercase">Chứng nhận</h5>
        <img src="${pageContext.request.contextPath}/images/boCongThuong.png"
             alt="Đã thông báo Bộ Công Thương" style="height: 50px"/>
      </div>
    </div>

    <hr class="border-light" />
    <div class="text-center small">
      © 2025 Công ty TNHH Space E-Learning
    </div>
  </div>
</footer>
