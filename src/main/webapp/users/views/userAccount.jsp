<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="p" value="${profile}" />
<c:set var="rawAvatar" value="${empty p.avatar ? '/images/Avatar.jpg' : p.avatar}"/>
<c:choose>
  <c:when test="${fn:startsWith(rawAvatar,'http')}">
    <c:set var="avatarSrc" value="${rawAvatar}"/>
  </c:when>
  <c:otherwise>
    <c:set var="avatarSrc" value="${ctx}${rawAvatar}"/>
  </c:otherwise>
</c:choose>
<c:set var="successMsg" value="${requestScope.successMessage}" />
<c:set var="errorMsg" value="${requestScope.errorMessage}" />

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
            --green-600: #16a34a;
            --green-700: #15803d;
            --emerald-700: #047857;
            --emerald-500: #10b981;
            --slate-600: #475569;
            --slate-500: #64748b;
            --slate-200: #e2e8f0;
            --card: #ffffff;
            --ring: #e5e7eb;
        }
        .account-page {
            background: radial-gradient(1200px 800px at 10% -10%, rgba(16, 185, 129, 0.15), transparent 60%), radial-gradient(900px 600px at 110% 0%, rgba(14, 165, 233, 0.12), transparent 55%), #f6faf7;
            min-height: 100vh;
        }
        .hero { position: relative; background: linear-gradient(135deg, #0f5132, #0b2e23); padding: 36px 0 64px; overflow: hidden; }
        .hero::before { content: ""; position: absolute; inset: -20%; background: radial-gradient(800px 400px at 0% 0%, rgba(16, 185, 129, 0.25), transparent 60%), radial-gradient(700px 500px at 120% 30%, rgba(14, 165, 233, 0.22), transparent 55%); filter: blur(8px); }
        .hero-inner { position: relative; z-index: 1; }
        .text-white-70 { color: rgba(255, 255, 255, 0.75); }
        .hero-icon { width: 56px; height: 56px; border-radius: 14px; display: grid; place-items: center; background: rgba(255, 255, 255, 0.12); border: 1px solid rgba(255, 255, 255, 0.2); color: #fff; font-size: 26px; backdrop-filter: blur(6px); }
        .hero-wave { position: absolute; left: 0; right: 0; bottom: -1px; height: 40px; background: radial-gradient(60% 30px at 50% 0, rgba(255, 255, 255, 0.9), transparent 70%); }
        .main { margin-top: -40px; padding-bottom: 40px; }
        .grid { display: grid; grid-template-columns: 320px 1fr; gap: 16px; }
        .glass { background: rgba(255, 255, 255, 0.7); border: 1px solid rgba(255, 255, 255, 0.6); backdrop-filter: blur(10px); border-radius: 18px; padding: 16px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.06); }
        .card-left .avatar-ring { position: relative; width: 132px; height: 132px; margin: 0 auto; border-radius: 50%; padding: 6px; background: conic-gradient(from 180deg, #22c55e, #0ea5e9, #a3e635, #22c55e); }
        .card-left .avatar { width: 100%; height: 100%; border-radius: 50%; object-fit: cover; display: block; border: 3px solid #fff; }
        .btn-change { position: absolute; right: 0; bottom: 0; transform: translate(20%, 20%); width: 40px; height: 40px; border-radius: 50%; border: 0; display: grid; place-items: center; background: #fff; color: var(--green-700); box-shadow: 0 8px 22px rgba(16, 185, 129, 0.25); }
        .chips { display: flex; gap: 8px; justify-content: center; margin-top: 10px; flex-wrap: wrap; }
        .chip { padding: 6px 10px; border-radius: 999px; border: 1px solid #e2e8f0; background: #fff; font-size: 12px; color: var(--slate-600); }
        .quick-actions { display: grid; gap: 8px; }
        .btn-quiet { border: 1px solid var(--ring); background: #fff; color: #111827; border-radius: 12px; padding: 10px 12px; text-align: left; font-weight: 600; }
        .btn-quiet:hover { background: #f8fafc; }
        .card-right { background: var(--card); border: 1px solid var(--ring); border-radius: 18px; overflow: hidden; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.06); }
        .card-head { padding: 12px 16px; border-bottom: 1px solid #f1f5f9; background: linear-gradient(90deg, rgba(34, 197, 94, 0.08), transparent); }
        .card-title { font-weight: 800; color: #0f5132; }
        .card-body { padding: 16px; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px 16px; }
        .field { display: flex; flex-direction: column; gap: 6px; }
        .lbl { font-weight: 700; color: var(--slate-600); }
        .form-control, .form-select { padding: 10px 12px; border-radius: 12px; border: 1px solid var(--ring); background: #fff; }
        .form-control:focus, .form-select:focus { outline: none; border-color: #a7f3d0; box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.12); }
        .actions { grid-column: 1 / -1; display: flex; justify-content: flex-end; margin-top: 4px; }
        .btn-save { background: linear-gradient(135deg, #22c55e, #16a34a); color: #fff; border: 0; border-radius: 12px; padding: 10px 14px; font-weight: 800; box-shadow: 0 10px 24px rgba(34, 197, 94, 0.25); }
        .btn-save:disabled { opacity: 0.8; cursor: not-allowed; }
        .modal-backdrop { position: fixed; inset: 0; background: rgba(0, 0, 0, 0.35); display: grid; place-items: center; z-index: 1050; }
        .modal-card { width: min(560px, 94vw); background: #fff; border-radius: 16px; overflow: hidden; box-shadow: 0 24px 60px rgba(0, 0, 0, 0.2); border: 1px solid var(--ring); }
        .modal-header, .modal-footer { padding: 12px 16px; display: flex; align-items: center; justify-content: space-between; background: #f8fafc; }
        .modal-body { padding: 16px; }
        .btn-close { border: 0; background: transparent; width: 32px; height: 32px; }
        .input-wrap { position: relative; }
        .input-wrap .form-control { padding-right: 44px; }
        .eye { position: absolute; right: 8px; top: 50%; transform: translateY(-50%); width: 34px; height: 34px; border: 1px solid var(--ring); border-radius: 8px; background: #fff; display: grid; place-items: center; color: #334155; }
        .strength .bar { height: 8px; background: #eef2f7; border-radius: 999px; overflow: hidden; }
        .strength .fill { height: 100%; width: 0; transition: width 0.25s ease; border-radius: 999px; }
        .strength .fill.weak { background: #ef4444; }
        .strength .fill.medium { background: #f59e0b; }
        .strength .fill.good { background: #22c55e; }
        .strength .fill.strong { background: #16a34a; }
        .container { max-width: 1100px; }
        hr { margin: 14px 0; color: #e5e7eb; }
        @media (max-width: 991.98px) {
            .grid { grid-template-columns: 1fr; }
            .form-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body class="account-page">
    <header class="hero">
        <div class="hero-inner container">
            <div class="d-flex align-items-center gap-3">
                <div class="hero-icon">
                    <i class="bi bi-person-gear"></i>
                </div>
                <div>
                    <h1 class="display-6 fw-bold m-0 text-white">Hồ sơ cá nhân</h1>
                    <p class="m-0 text-white-70">
                        Quản lý thông tin của bạn và tuỳ chỉnh tài khoản.
                    </p>
                </div>
            </div>
        </div>
        <div class="hero-wave"></div>
    </header>

    <main class="container main">
        <div class="grid">
            <aside class="glass card-left">
                <div class="text-center">
                    <div class="avatar-ring">
                        <img id="avatarPreview" src="${avatarSrc}" class="avatar" alt="avatar" />
                        <button class="btn-change" onclick="pickAvatar()" title="Đổi ảnh">
                            <i class="bi bi-camera"></i>
                        </button>
                    </div>
                    <h5 class="mt-3 mb-1 fw-bold">
                        <c:choose>
                            <c:when test="${not empty p.firstName or not empty p.lastName}">
                                ${p.firstName} ${p.lastName}
                            </c:when>
                            <c:otherwise>
                                ${p.username}
                            </c:otherwise>
                        </c:choose>
                    </h5>
                    <div class="small text-muted">${p.email}</div>
                    <div class="chips">
                        <span class="chip"><i class="bi bi-shield-check me-1"></i> Đã xác thực</span>
                        <span class="chip"><i class="bi bi-people me-1"></i> Thành viên</span>
                    </div>
                </div>
                <hr />
                <div class="quick-actions">
                    <button class="btn-quiet" onclick="openPwModal()">
                        <i class="bi bi-key me-2"></i> Đổi mật khẩu
                    </button>
                </div>
                <input id="avatarFile" name="avatarFile" form="profileForm" class="d-none" type="file" accept="image/*" onchange="onAvatarFile(event)" />
                <input type="hidden" id="existingAvatar" name="existingAvatar" form="profileForm" value="${p.avatar}" />
                <input type="hidden" id="deleteAvatarFlag" name="deleteAvatar" form="profileForm" value="false" />
            </aside>

            <section class="card-right">
                <div class="card-head">
                    <div class="card-title">
                        <i class="bi bi-pencil-square me-2"></i>Chỉnh sửa thông tin
                    </div>
                </div>
                <div class="card-body">
                    <form class="form-grid" method="post" action="${ctx}/user/account" id="profileForm" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="save">
                        <div class="field">
                            <label class="lbl"><i class="bi bi-person-badge me-1"></i>Username</label>
                            <input name="username" type="text" class="form-control" placeholder="username" value="${p.username}" required>
                        </div>
                        <div class="field">
                            <label class="lbl"><i class="bi bi-envelope me-1"></i>Email</label>
                            <input type="email" class="form-control" value="${p.email}" disabled title="Không thể thay đổi email">
                        </div>
                        <div class="field">
                            <label class="lbl"><i class="bi bi-person me-1"></i>Họ</label>
                            <input name="lastName" type="text" class="form-control" placeholder="vd: Trần" value="${p.lastName}" required>
                        </div>
                        <div class="field">
                            <label class="lbl"><i class="bi bi-person me-1"></i>Tên</label>
                            <input name="firstName" type="text" class="form-control" placeholder="vd: Ngân" value="${p.firstName}" required>
                        </div>
                        <div class="field">
                            <label class="lbl"><i class="bi bi-gender-ambiguous me-1"></i>Giới tính</label>
                            <select name="gender" class="form-select">
                                <option value="" ${empty p.gender ? 'selected' : ''}>-- Chọn --</option>
                                <option value="male" ${p.gender == 'male' ? 'selected' : ''}>Nam</option>
                                <option value="female" ${p.gender == 'female' ? 'selected' : ''}>Nữ</option>
                                <option value="other" ${p.gender == 'other' ? 'selected' : ''}>Khác</option>
                            </select>
                        </div>
                        <div class="actions">
                            <button type="submit" class="btn-save">
                                <i class="bi bi-save me-2"></i>Lưu thay đổi
                            </button>
                        </div>
                    </form>
                </div>
            </section>
        </div>
    </main>

    <div id="pwModal" class="modal-backdrop" style="display: none;">
        <div class="modal-card">
            <div class="modal-header">
                <h5 class="mb-0"><i class="bi bi-key me-2"></i>Đổi mật khẩu</h5>
                <button type="button" class="btn-close" onclick="closePwModal()"></button>
            </div>
            <div class="modal-body">
                <form method="post" action="${ctx}/user/account" id="passwordForm">
                    <input type="hidden" name="action" value="changePassword">
                    <label class="form-label fw-semibold">Mật khẩu mới</label>
                    <div class="input-wrap">
                        <input type="password" name="newPwd" id="newPwd" class="form-control" autocomplete="new-password" placeholder="Tối thiểu 6 ký tự" oninput="updatePasswordStrength()">
                        <button type="button" class="eye" onclick="togglePasswordVisibility('newPwd', 'newPwdEye')">
                            <i id="newPwdEye" class="bi bi-eye"></i>
                        </button>
                    </div>
                    <small id="lengthCheck" class="d-block mt-1 text-danger">Yêu cầu: ít nhất 6 ký tự</small>
                    <div class="strength mt-2" aria-hidden="true">
                        <div class="bar"><div id="strengthBar" class="fill weak" style="width: 0%"></div></div>
                        <div class="label small ms-1">Độ mạnh: <b id="strengthLabel">Yếu</b></div>
                    </div>
                    <label class="form-label fw-semibold mt-3">Xác nhận mật khẩu</label>
                    <div class="input-wrap">
                        <input type="password" id="confirmPwd" class="form-control" autocomplete="new-password" placeholder="Nhập lại mật khẩu" oninput="checkPasswordMatch()">
                        <button type="button" class="eye" onclick="togglePasswordVisibility('confirmPwd', 'confirmPwdEye')">
                            <i id="confirmPwdEye" class="bi bi-eye"></i>
                        </button>
                    </div>
                    <small id="matchCheck" class="d-block mt-1"></small>
                </form>
            </div>
            <div class="modal-footer">
                <button class="btn btn-light" onclick="closePwModal()">Huỷ</button>
                <button class="btn btn-success" onclick="savePassword()" id="savePwBtn" disabled>
                    <i class="bi bi-save me-1"></i> Lưu
                </button>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.all.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function pickAvatar() { document.getElementById('avatarFile').click(); }
        function onAvatarFile(e) {
            const file = e.target.files?.[0];
            if (!file) return;
            const url = URL.createObjectURL(file);
            document.getElementById('avatarPreview').src = url;
            document.getElementById('deleteAvatarFlag').value = 'false';
        }
        function clearAvatarSelection() {
             document.getElementById('avatarFile').value = '';
             document.getElementById('avatarPreview').src = "${avatarSrc}";
             document.getElementById('deleteAvatarFlag').value = 'true';
        }
        let showNewPwd = false;
        let showConfirmPwd = false;
        function openPwModal() {
            document.getElementById('pwModal').style.display = 'grid';
            document.getElementById('newPwd').value = '';
            document.getElementById('confirmPwd').value = '';
            updatePasswordStrength();
            checkPasswordMatch();
        }
        function closePwModal() { document.getElementById('pwModal').style.display = 'none'; }
        function togglePasswordVisibility(fieldId, eyeIconId) {
            const field = document.getElementById(fieldId);
            const eyeIcon = document.getElementById(eyeIconId);
            if (field.type === 'password') { field.type = 'text'; eyeIcon.className = 'bi bi-eye-slash'; }
            else { field.type = 'password'; eyeIcon.className = 'bi bi-eye'; }
        }
        function updatePasswordStrength() {
            const password = document.getElementById('newPwd').value;
            const strengthBar = document.getElementById('strengthBar');
            const strengthLabel = document.getElementById('strengthLabel');
            const lengthCheck = document.getElementById('lengthCheck');
            const checks = { length: password.length >= 6, lower: /[a-z]/.test(password), upper: /[A-Z]/.test(password), digit: /\d/.test(password), special: /[^A-Za-z0-9]/.test(password) };
            const strengthScore = Object.values(checks).filter(Boolean).length;
            const strengthPercent = (strengthScore / 5) * 100;
            strengthBar.style.width = strengthPercent + '%';
            let strengthClass = 'weak'; let label = 'Yếu';
            if (strengthScore <= 2) { strengthClass = 'weak'; label = 'Yếu'; }
            else if (strengthScore === 3) { strengthClass = 'medium'; label = 'Trung bình'; }
            else if (strengthScore === 4) { strengthClass = 'good'; label = 'Khá'; }
            else { strengthClass = 'strong'; label = 'Mạnh'; }
            strengthBar.className = 'fill ' + strengthClass;
            strengthLabel.textContent = label;
            if (checks.length) { lengthCheck.textContent = 'Hợp lệ: ≥ 6 ký tự'; lengthCheck.className = 'd-block mt-1 text-success'; }
            else { lengthCheck.textContent = 'Yêu cầu: ít nhất 6 ký tự'; lengthCheck.className = 'd-block mt-1 text-danger'; }
            checkPasswordMatch();
        }
        function checkPasswordMatch() {
            const newPwd = document.getElementById('newPwd').value;
            const confirmPwd = document.getElementById('confirmPwd').value;
            const matchCheck = document.getElementById('matchCheck');
            const savePwBtn = document.getElementById('savePwBtn');
            if (!confirmPwd) { matchCheck.textContent = ''; matchCheck.className = 'd-block mt-1'; savePwBtn.disabled = true; return; }
            if (confirmPwd === newPwd) { matchCheck.textContent = 'Khớp mật khẩu'; matchCheck.className = 'd-block mt-1 text-success'; savePwBtn.disabled = newPwd.length < 6; }
            else { matchCheck.textContent = 'Mật khẩu xác nhận không trùng khớp'; matchCheck.className = 'd-block mt-1 text-danger'; savePwBtn.disabled = true; }
        }
        function savePassword() {
            const newPwd = document.getElementById('newPwd').value;
            const confirmPwd = document.getElementById('confirmPwd').value;
            if (newPwd.length < 6) { Swal.fire({ icon: 'warning', title: 'Mật khẩu yếu', text: 'Mật khẩu phải từ 6 ký tự trở lên.', confirmButtonColor: '#16a34a' }); return; }
            if (newPwd !== confirmPwd) { Swal.fire({ icon: 'error', title: 'Lỗi', text: 'Mật khẩu xác nhận không trùng khớp.', confirmButtonColor: '#16a34a' }); return; }
            document.getElementById('passwordForm').submit();
        }
        document.getElementById('profileForm').addEventListener('submit', function(e) {
            const username = this.username.value.trim();
            const firstName = this.firstName.value.trim();
            const lastName = this.lastName.value.trim();
            if (!username || !firstName || !lastName) {
                e.preventDefault();
                Swal.fire({ icon: 'warning', title: 'Thiếu thông tin', text: 'Vui lòng nhập đầy đủ Username, Họ và Tên.', confirmButtonColor: '#16a34a' });
                return false;
            }
        });
        document.getElementById('pwModal').addEventListener('click', function(e) { if (e.target === this) { closePwModal(); } });

        document.addEventListener('DOMContentLoaded', () => {
            const successMsg = "${fn:escapeXml(successMsg)}";
            const errorMsg = "${fn:escapeXml(errorMsg)}";
            if (successMsg) {
                Swal.fire({ icon: 'success', title: 'Thành công!', text: successMsg, confirmButtonText: 'OK', confirmButtonColor: '#16a34a' });
            } else if (errorMsg) {
                 Swal.fire({ icon: 'error', title: 'Có lỗi xảy ra', text: errorMsg, confirmButtonText: 'Đóng', confirmButtonColor: '#dc3545' });
            }
            if (window.location.search.includes('msg=') || window.location.search.includes('error=')) {
                 const url = new URL(window.location);
                 url.searchParams.delete('msg');
                 url.searchParams.delete('error');
                 window.history.replaceState({}, document.title, url);
            }
        });
    </script>
</body>
</html>