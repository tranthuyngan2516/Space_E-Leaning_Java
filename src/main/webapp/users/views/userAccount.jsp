<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="p" value="${profile}" />

<c:set var="avatarSrc" value="${ctx}/images/Avatar.jpg" />
<c:if test="${not empty p.avatar}">
    <c:choose>
        <c:when test="${fn:startsWith(p.avatar, 'http')}">
            <c:set var="avatarSrc" value="${p.avatar}" />
        </c:when>
        <c:otherwise>
            <c:set var="avatarSrc" value="${ctx}${p.avatar}" />
        </c:otherwise>
    </c:choose>
</c:if>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hồ sơ cá nhân</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <style>
        :root {
            --primary: #16a34a; --primary-hover: #15803d;
            --bg-gradient: radial-gradient(1200px 800px at 10% -10%, rgba(16, 185, 129, 0.15), transparent 60%), #f8fafc;
        }
        body { background: var(--bg-gradient); min-height: 100vh; }
        .hero { background: linear-gradient(135deg, #0f5132, #0b2e23); padding: 40px 0 70px; position: relative; overflow: hidden; }
        .hero-icon { width: 56px; height: 56px; background: rgba(255,255,255,0.15); border-radius: 14px; display: grid; place-items: center; color: white; font-size: 24px; backdrop-filter: blur(5px); }
        .main-card { margin-top: -50px; border-radius: 16px; border: 0; box-shadow: 0 10px 40px -10px rgba(0,0,0,0.1); overflow: hidden; }
        .avatar-wrapper { width: 140px; height: 140px; border-radius: 50%; padding: 4px; background: white; margin: 0 auto; position: relative; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        .avatar-img { width: 100%; height: 100%; border-radius: 50%; object-fit: cover; }
        .btn-upload { position: absolute; bottom: 5px; right: 5px; width: 36px; height: 36px; border-radius: 50%; background: white; border: 1px solid #e5e7eb; display: grid; place-items: center; color: var(--primary); cursor: pointer; transition: 0.2s; }
        .btn-upload:hover { background: #f3f4f6; transform: scale(1.05); }
        .strength-bar { height: 6px; border-radius: 3px; background: #e5e7eb; margin-top: 8px; overflow: hidden; }
        .strength-fill { height: 100%; width: 0; transition: width 0.3s ease, background 0.3s; }
        .eye-icon { cursor: pointer; position: absolute; right: 10px; top: 50%; transform: translateY(-50%); color: #6c757d; }
    </style>
</head>
<body>
    
    <header class="hero">
        <div class="container position-relative z-1">
            <div class="d-flex align-items-center gap-3">
                <div class="hero-icon"><i class="bi bi-person-gear"></i></div>
                <div>
                    <h1 class="h3 fw-bold text-white mb-0">Hồ sơ cá nhân</h1>
                    <p class="text-white-50 mb-0">Quản lý thông tin và bảo mật tài khoản</p>
                </div>
            </div>
        </div>
    </header>

    <main class="container mb-5">
        <div class="row g-4 justify-content-center">
            
            <div class="col-lg-4 col-md-5">
                <div class="card main-card h-100">
                    <div class="card-body text-center p-4">
                        <div class="avatar-wrapper mb-3">
                            <img id="avatarPreview" src="${avatarSrc}" class="avatar-img" alt="User Avatar" onerror="this.src='${ctx}/images/Avatar.jpg'">
                            <button type="button" class="btn-upload shadow-sm" onclick="triggerFileUpload()">
                                <i class="bi bi-camera-fill"></i>
                            </button>
                        </div>
                        <h5 class="fw-bold mb-1">${fn:escapeXml(p.lastName)} ${fn:escapeXml(p.firstName)}</h5>
                        <p class="text-muted small mb-3">${fn:escapeXml(p.username)}</p>
                        
                        <div class="d-flex justify-content-center gap-2 mb-4">
                            <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3">
                                <i class="bi bi-check-circle me-1"></i>Thành viên
                            </span>
                        </div>
                        <hr class="text-secondary-subtle">
                        <div class="d-grid">
                            <button class="btn btn-outline-dark fw-medium py-2" onclick="openPwModal()">
                                <i class="bi bi-key me-2"></i>Đổi mật khẩu
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-8 col-md-7">
                <div class="card main-card h-100">
                    <div class="card-header bg-white border-bottom py-3 px-4">
                        <h6 class="mb-0 fw-bold text-success">
                            <i class="bi bi-pencil-square me-2"></i>Thông tin chi tiết
                        </h6>
                    </div>
                    <div class="card-body p-4">
                        <form action="${ctx}/user/account" method="post" enctype="multipart/form-data" id="profileForm">
                            <input type="hidden" name="action" value="save">
                            <input type="file" id="avatarFile" name="avatarFile" class="d-none" accept="image/*" onchange="previewImage(event)">
                            <input type="hidden" name="existingAvatar" value="${fn:escapeXml(p.avatar)}">
                            <input type="hidden" name="deleteAvatar" id="deleteAvatarFlag" value="false">

                            <div class="row g-3">
                                <div class="col-12">
                                    <label class="form-label fw-semibold text-secondary small">Email (Không thể thay đổi)</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light"><i class="bi bi-envelope"></i></span>
                                        <input type="email" class="form-control bg-light" value="${fn:escapeXml(p.email)}" disabled readonly>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <label class="form-label fw-semibold text-secondary small">Username</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-person-badge"></i></span>
                                        <input type="text" name="username" class="form-control" value="${fn:escapeXml(p.username)}" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold text-secondary small">Họ</label>
                                    <input type="text" name="lastName" class="form-control" value="${fn:escapeXml(p.lastName)}" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold text-secondary small">Tên</label>
                                    <input type="text" name="firstName" class="form-control" value="${fn:escapeXml(p.firstName)}" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold text-secondary small">Giới tính</label>
                                    <select name="gender" class="form-select">
                                        <option value="" ${empty p.gender ? 'selected' : ''}>-- Chọn --</option>
                                        <option value="male" ${p.gender == 'male' ? 'selected' : ''}>Nam</option>
                                        <option value="female" ${p.gender == 'female' ? 'selected' : ''}>Nữ</option>
                                        <option value="other" ${p.gender == 'other' ? 'selected' : ''}>Khác</option>
                                    </select>
                                </div>
                            </div>
                            
                            <div class="mt-4 d-flex justify-content-end">
                                <button type="submit" class="btn btn-success px-4 py-2 fw-bold shadow-sm">
                                    <i class="bi bi-save me-2"></i>Lưu thay đổi
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <div class="modal fade" id="pwModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg rounded-4">
                <div class="modal-header border-bottom-0 pb-0">
                    <h5 class="modal-title fw-bold"><i class="bi bi-shield-lock me-2"></i>Đổi mật khẩu</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <form action="${ctx}/user/account" method="post" id="pwdForm">
                        <input type="hidden" name="action" value="changePassword">
                        
                        <div class="mb-3 position-relative">
                            <label class="form-label fw-semibold small">Mật khẩu mới</label>
                            <input type="password" name="newPwd" id="newPwd" class="form-control" placeholder="Tối thiểu 6 ký tự" oninput="checkStrength()">
                            <i class="bi bi-eye-slash eye-icon" id="eye1" onclick="toggleEye('newPwd', 'eye1')"></i>
                            <div class="strength-bar"><div id="bar" class="strength-fill"></div></div>
                            <small id="strengthText" class="text-muted" style="font-size: 0.75rem;">Độ mạnh: Chưa nhập</small>
                        </div>

                        <div class="mb-3 position-relative">
                            <label class="form-label fw-semibold small">Xác nhận mật khẩu</label>
                            <input type="password" id="confirmPwd" class="form-control" placeholder="Nhập lại mật khẩu" oninput="checkMatch()">
                            <i class="bi bi-eye-slash eye-icon" id="eye2" onclick="toggleEye('confirmPwd', 'eye2')"></i>
                            <small id="matchMsg" class="d-block mt-1" style="font-size: 0.8rem; min-height: 1.2em;"></small>
                        </div>

                        <div class="d-grid mt-4">
                            <button type="button" id="btnSavePwd" onclick="submitPwd()" class="btn btn-primary fw-bold" disabled>Xác nhận đổi</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        function triggerFileUpload() { document.getElementById('avatarFile').click(); }
        function previewImage(event) {
            const file = event.target.files[0];
            if (file) {
                document.getElementById('avatarPreview').src = URL.createObjectURL(file);
                document.getElementById('deleteAvatarFlag').value = 'false';
            }
        }

        const modal = new bootstrap.Modal(document.getElementById('pwModal'));
        function openPwModal() { modal.show(); }
        
        function toggleEye(inputId, iconId) {
            const input = document.getElementById(inputId);
            const icon = document.getElementById(iconId);
            if(input.type === 'password') {
                input.type = 'text';
                icon.classList.replace('bi-eye-slash', 'bi-eye');
            } else {
                input.type = 'password';
                icon.classList.replace('bi-eye', 'bi-eye-slash');
            }
        }

        function checkStrength() {
            const val = document.getElementById('newPwd').value;
            const bar = document.getElementById('bar');
            const txt = document.getElementById('strengthText');
            
            let score = 0;
            if(val.length >= 6) score++;
            if(/[A-Z]/.test(val)) score++;
            if(/[0-9]/.test(val)) score++;
            if(/[^A-Za-z0-9]/.test(val)) score++;

            let color = '#ef4444'; 
            let width = '0%';
            let label = 'Quá ngắn';

            if(val.length > 0 && val.length < 6) { width = '20%'; label = 'Quá ngắn'; }
            else if(score === 1) { width = '40%'; label = 'Yếu'; color = '#ef4444'; }
            else if(score === 2) { width = '60%'; label = 'Trung bình'; color = '#f59e0b'; }
            else if(score >= 3) { width = '80%'; label = 'Mạnh'; color = '#22c55e'; }
            else if(score === 4) { width = '100%'; label = 'Rất mạnh'; color = '#16a34a'; }

            bar.style.width = width;
            bar.style.backgroundColor = color;
            txt.innerText = 'Độ mạnh: ' + label;
            checkMatch();
        }

        function checkMatch() {
            const p1 = document.getElementById('newPwd').value;
            const p2 = document.getElementById('confirmPwd').value;
            const msg = document.getElementById('matchMsg');
            const btn = document.getElementById('btnSavePwd');

            if(p2 === '') { msg.innerText = ''; btn.disabled = true; return; }
            
            if(p1 === p2 && p1.length >= 6) {
                msg.innerText = 'Mật khẩu khớp!';
                msg.className = 'd-block mt-1 text-success';
                btn.disabled = false;
            } else {
                msg.innerText = p1.length < 6 ? 'Mật khẩu phải >= 6 ký tự' : 'Mật khẩu không khớp';
                msg.className = 'd-block mt-1 text-danger';
                btn.disabled = true;
            }
        }

        function submitPwd() {
            document.getElementById('pwdForm').submit();
        }

        document.addEventListener('DOMContentLoaded', () => {
            const success = "${fn:escapeXml(successMessage)}";
            const error = "${fn:escapeXml(errorMessage)}";
            
            if(success) Swal.fire({ icon: 'success', title: 'Thành công', text: success, timer: 2000, showConfirmButton: false });
            if(error) Swal.fire({ icon: 'error', title: 'Lỗi', text: error });

            if(window.location.search.includes('action')) {
                const url = new URL(window.location);
                url.searchParams.delete('action'); 
                window.history.replaceState({}, '', url);
            }
        });
    </script>
</body>
</html>