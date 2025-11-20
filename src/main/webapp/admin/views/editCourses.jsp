<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="isEdit" value="${requestScope.isEditMode}" />
<c:set var="course" value="${requestScope.course}" />
<c:set var="errors" value="${requestScope.errors}" />
<c:set var="formError" value="${requestScope.formError}" />

<%
    if ("GET".equals(request.getMethod())) {
        session.removeAttribute("successMessage");
        session.removeAttribute("fromAction");
    }
%>

<div class="cf-wrap">
  <div class="cf-top">
    <h1 class="cf-title">
      <i class="bi bi-journal-text me-2"></i>
      ${isEdit ? "Chỉnh sửa khoá học" : "Thêm khoá học"}
    </h1>

    <div class="cf-actions">
      <button
        class="btn btn-success text-white"
        type="submit"
        form="courseForm"
        ${saving || uploadingImage ? 'disabled' : ''}
      >
        <c:choose>
          <c:when test="${saving}">
            <i class="bi bi-arrow-repeat me-1"></i> Đang lưu…
          </c:when>
          <c:otherwise>
            <i class="bi bi-save2 me-1"></i>
            ${isEdit ? "Lưu thay đổi" : "Thêm khoá học"}
          </c:otherwise>
        </c:choose>
      </button>

      <%-- <c:if test="${isEdit}">
        <button
          class="btn btn-danger text-white"
          type="button"
          id="deleteBtn"
          ${saving || uploadingImage ? 'disabled' : ''}
          title="Chỉ xoá khi khoá học đã đặt trạng thái Ngừng bán"
        >
          <i class="bi bi-trash3 me-1"></i> Xoá
        </button>
      </c:if> --%>
    </div>
  </div>

  <div class="cf-shell">
    <form id="courseForm" action="${pageContext.request.contextPath}/admin/edit${isEdit ? '?id=' : ''}${isEdit ? course.id : ''}" 
          method="post" enctype="multipart/form-data" novalidate>

      <c:if test="${isEdit}">
        <input type="hidden" name="id" value="${course.id}" />
      </c:if>
<%--       <input type="hidden" name="existingImage" value="${not empty course.image ? course.image : ''}">
 --%>
 			<input type="hidden" name="existingImage" value="${course.image != null ? course.image : ''}" />
      <div class="grid-2">
        <section class="card">
          <div class="card-body">
            <label class="label">Tên khoá học <span class="req">*</span></label>
            <input
              name="title"
              value="<c:out value='${course.title}'/>"
              type="text"
              class="input ${not empty errors.title ? 'error' : ''}"
              placeholder="VD: Lập trình Web Fullstack"
            />
            <c:if test="${not empty errors.title}">
              <div class="err">${errors.title}</div>
            </c:if>

            <label class="label mt-12">Mô tả <span class="req">*</span></label>
            <textarea
              name="description"
              class="input ${not empty errors.description ? 'error' : ''}"
              rows="3"
              placeholder="Khoá học giúp bạn..."
            ><c:out value='${course.description}'/></textarea>
            <c:if test="${not empty errors.description}">
              <div class="err">${errors.description}</div>
            </c:if>

            <label class="label mt-12">Danh mục <span class="req">*</span></label>
            <select name="category" class="select ${not empty errors.category ? 'error' : ''}">
              <option value="">-- Chọn --</option>
              <option value="Java" ${course.category == 'Java' ? 'selected' : ''}>Java</option>
              <option value="Database" ${course.category == 'Database' ? 'selected' : ''}>Database</option>
              <option value="DevOps" ${course.category == 'DevOps' ? 'selected' : ''}>DevOps</option>
              <option value="Security" ${course.category == 'Security' ? 'selected' : ''}>Security</option>
              <option value="Other" ${course.category == 'Other' ? 'selected' : ''}>Other</option>
            </select>
            <c:if test="${not empty errors.category}">
              <div class="err">${errors.category}</div>
            </c:if>
          </div>
        </section>

        <section class="card">
          <div class="card-body">
            <div class="grid-2 gap-12">

              <c:set var="priceDisplay" value="${course.type == 'FREE' ? 0 : (empty course.price ? '' : course.price)}" />

              <div>
                <label class="label">
                  Giá
                  <span class="req" <c:if test="${course.type != 'FREE'}">style="display: inline"</c:if><c:if test="${course.type == 'FREE'}">style="display: none"</c:if>>*</span>
                </label>

                <input
                  name="price"
                  value="${priceDisplay}"
                  type="text"
                  inputmode="numeric"
                  class="input text-end ${not empty errors.price ? 'error' : ''}"
                  placeholder="0"
                  id="priceInput"
                  <c:if test="${course.type == 'FREE'}">readonly style="background-color: #f3f4f6;"</c:if>
                />

                <c:if test="${course.type == 'FREE'}">
                  <small class="hint">Khoá học miễn phí</small>
                </c:if>
                <c:if test="${not empty errors.price}">
                  <div class="err">${errors.price}</div>
                </c:if>
              </div>

              <div>
                <label class="label">Loại <span class="req">*</span></label>
                <select name="type" class="select ${not empty errors.type ? 'error' : ''}" id="typeSelect">
                  <option value="">-- Chọn --</option>
                  <option value="PAID" ${course.type == 'PAID' ? 'selected' : ''}>PAID</option>
                  <option value="FREE" ${course.type == 'FREE' ? 'selected' : ''}>FREE</option>
                </select>
                <c:if test="${not empty errors.type}">
                  <div class="err">${errors.type}</div>
                </c:if>
              </div>

              <div>
                <label class="label">Hình thức <span class="req">*</span></label>
                <select name="mode" class="select ${not empty errors.mode ? 'error' : ''}">
                  <option value="">-- Chọn --</option>
                  <option value="self-paced" ${course.mode == 'self-paced' ? 'selected' : ''}>Tự học</option>
                  <option value="instructor_led" ${course.mode == 'instructor_led' ? 'selected' : ''}>Có giảng viên hướng dẫn</option>
                </select>
                <c:if test="${not empty errors.mode}">
                  <div class="err">${errors.mode}</div>
                </c:if>
              </div>

              <div>
                <label class="label">Ngôn ngữ <span class="req">*</span></label>
                <select name="language" class="select ${not empty errors.language ? 'error' : ''}">
                  <option value="">-- Chọn --</option>
                  <option value="vi" ${course.language == 'vi' ? 'selected' : ''}>Tiếng Việt</option>
                  <option value="en" ${course.language == 'en' ? 'selected' : ''}>Tiếng Anh</option>
                </select>
                <c:if test="${not empty errors.language}">
                  <div class="err">${errors.language}</div>
                </c:if>
              </div>
            </div>

            <hr class="my-3" />

            <div>
              <label class="label">Trạng thái bán <span class="req">*</span></label>
              <div class="radios">
                <label class="radio">
                  <input type="radio" name="status" value="AVAILABLE" ${course.status == 'AVAILABLE' or empty course.status ? 'checked' : ''}/>
                  <span>Đang bán</span>
                </label>
                <label class="radio">
                  <input type="radio" name="status" value="DISCONTINUED" ${course.status == 'DISCONTINUED' ? 'checked' : ''}/>
                  <span>Ngừng bán</span>
                </label>
              </div>
              <c:if test="${not empty errors.status}">
                <div class="err">${errors.status}</div>
              </c:if>
            </div>
          </div>
        </section>

        <section class="card span-2">
          <div class="card-body">
            <div class="grid-2 gap-12">
              <div>
                <label class="label">Ảnh bìa <span class="req">*</span></label>
                <input
                  id="fileInput"
                  name="image"
                  type="file"
                  accept="image/*"
                  class="input ${not empty errors.image ? 'error' : ''}"
                />
                <c:if test="${not empty errors.image}">
                  <div class="err">${errors.image}</div>
                </c:if>
                <c:if test="${not empty imageError}">
                  <div class="warn">${imageError}</div>
                </c:if>
                <c:if test="${uploadingImage}">
                  <div class="warn">
                    <i class="bi bi-cloud-upload me-1"></i>Đang upload...
                  </div>
                </c:if>
              </div>

              <div>
                <div class="preview">
                  <c:choose>
                    <c:when test="${not empty imagePreview or not empty course.image}">
                      <img id="imagePreview" src="${pageContext.request.contextPath}${not empty imagePreview ? imagePreview : course.image}" alt="preview" loading="lazy" />
                    </c:when>
                    <c:otherwise>
                      <div class="preview-empty">
                        <i class="bi bi-image"></i>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </div>
                <div class="mt-8">
                  <button class="btn btn-ghost" type="button" id="clearImageBtn">
                    <i class="bi bi-x-circle me-1"></i> Xoá ảnh
                  </button>
                </div>
              </div>
            </div>
          </div>
        </section>
      </div>

      <c:if test="${not empty formError}">
        <div class="alert">
          <i class="bi bi-exclamation-triangle me-2"></i>${formError}
        </div>
      </c:if>
    </form>
  </div>
</div>

<c:if test="${isEdit}">
  <form action="${pageContext.request.contextPath}/admin/edit?id=${course.id}" method="post" id="deleteForm" class="d-none">
    <input type="hidden" name="action" value="delete">
  </form>
</c:if>


<script>
document.addEventListener('DOMContentLoaded', () => {
    const typeSelect = document.getElementById('typeSelect');
    const fileInput = document.getElementById('fileInput');
    const imagePreview = document.getElementById('imagePreview');
    const clearImageBtn = document.getElementById('clearImageBtn');
    const deleteBtn = document.getElementById('deleteBtn');
    const deleteForm = document.getElementById('deleteForm');
    const courseForm = document.getElementById('courseForm');

    if (typeSelect) {
        typeSelect.addEventListener('change', function() {
            const priceContainer = document.querySelector('input[name="price"]').closest('div');
            const priceInput = document.querySelector('input[name="price"]');
            const priceReq = priceContainer.querySelector('.req');
            const priceError = priceContainer.querySelector('.err');
            const priceHint = priceContainer.querySelector('.hint');
            
            if (this.value === 'FREE') {
                priceInput.value = '0';
                priceInput.readOnly = true;
                priceInput.style.backgroundColor = '#f3f4f6';
                
                if (priceReq) priceReq.style.display = 'none';
                
                if (priceError) priceError.remove();
                
                if (!priceHint) {
                    const hint = document.createElement('small');
                    hint.className = 'hint';
                    hint.textContent = 'Khoá học miễn phí';
                    priceContainer.appendChild(hint);
                }
            } else {
                priceInput.readOnly = false;
                priceInput.style.backgroundColor = '';
                
                if (priceReq) priceReq.style.display = 'inline';
                
                if (priceHint) priceHint.remove();
                
                if (priceInput.value === '0') {
                    priceInput.value = '';
                }
            }
        });

        if (typeSelect.value === 'FREE') {
            const priceInput = document.querySelector('input[name="price"]');
            const priceContainer = priceInput.closest('div');
            const priceReq = priceContainer.querySelector('.req');
            const priceHint = priceContainer.querySelector('.hint');
            
            priceInput.readOnly = true;
            priceInput.style.backgroundColor = '#f3f4f6';
            
            if (priceReq) priceReq.style.display = 'none';
            
            if (!priceHint) {
                const hint = document.createElement('small');
                hint.className = 'hint';
                hint.textContent = 'Khoá học miễn phí - Giá luôn bằng 0';
                priceContainer.appendChild(hint);
            }
        }
    }

    if (fileInput) {
        fileInput.addEventListener('change', function(event) {
            const file = event.target.files[0];
            if (file && file.type.startsWith('image/')) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    if (imagePreview) {
                        imagePreview.src = e.target.result;
                        imagePreview.style.display = 'block';
                    } else {
                        const previewContainer = document.querySelector('.preview');
                        if (previewContainer) {
                            const newImagePreview = document.createElement('img');
                            newImagePreview.id = 'imagePreview';
                            newImagePreview.src = e.target.result;
                            newImagePreview.alt = 'preview';
                            newImagePreview.loading = 'lazy';
                            newImagePreview.style.width = '100%';
                            newImagePreview.style.height = '100%';
                            newImagePreview.style.objectFit = 'cover';
                            previewContainer.innerHTML = '';
                            previewContainer.appendChild(newImagePreview);
                        }
                    }
                    const previewEmpty = document.querySelector('.preview-empty');
                    if (previewEmpty) previewEmpty.style.display = 'none';
                }
                reader.readAsDataURL(file);
            }
        });
    }

    if (clearImageBtn) {
        clearImageBtn.addEventListener('click', function() {
            if (fileInput) fileInput.value = '';
            if (imagePreview) {
                imagePreview.style.display = 'none';
                imagePreview.src = '';
            }
            const previewEmpty = document.querySelector('.preview-empty');
            if (previewEmpty) previewEmpty.style.display = 'grid';
        });
    }

    if (deleteBtn && deleteForm) {
        deleteBtn.addEventListener('click', function(event) {
            event.preventDefault();
            
            const statusRadio = document.querySelector('input[name="status"]:checked');
            if (statusRadio && statusRadio.value !== 'DISCONTINUED') {
                Swal.fire({
                    icon: 'info',
                    title: 'Chưa thể xoá',
                    text: 'Khoá học vẫn đang được bán nên không thể xoá.',
                    confirmButtonText: 'Đã hiểu',
                    confirmButtonColor: '#16a34a',
                });
                return;
            }

            Swal.fire({
                icon: 'warning',
                title: 'Xoá khoá học?',
                text: 'Hành động này chỉ xoá trên web quản trị. Học viên đã mua vẫn giữ khoá trong trang của họ.',
                showCancelButton: true,
                confirmButtonText: 'Xoá',
                cancelButtonText: 'Huỷ',
                confirmButtonColor: '#dc2626',
            }).then((result) => {
                if (result.isConfirmed) {
                    const originalText = deleteBtn.innerHTML;
                    deleteBtn.innerHTML = '<i class="bi bi-arrow-repeat me-1"></i> Đang xoá...';
                    deleteBtn.disabled = true;
                    
                    deleteForm.submit();
                }
            });
        });
    }

    function setupRealTimeValidation() {
        const inputs = courseForm.querySelectorAll('input, select, textarea');
        
        inputs.forEach(input => {
            input.addEventListener('blur', function() {
                validateField(this);
            });
            
            input.addEventListener('input', function() {
                if (this.classList.contains('error')) {
                    const errorElement = this.parentElement.querySelector('.err');
                    if (errorElement) {
                        errorElement.remove();
                    }
                    this.classList.remove('error');
                }
            });
        });
    }

    function validateField(field) {
        const value = field.value.trim();
        
        const errorElement = field.parentElement.querySelector('.err');
        if (errorElement) {
            errorElement.remove();
        }
        field.classList.remove('error');
        
        if (field.hasAttribute('required') && !value) {
            const errorMsg = document.createElement('div');
            errorMsg.className = 'err';
            errorMsg.textContent = 'Trường này là bắt buộc';
            field.parentElement.appendChild(errorMsg);
            field.classList.add('error');
            return false;
        }
        
        return true;
    }

    if (courseForm) {
        setupRealTimeValidation();
    }

    const successMessage = '<%= request.getAttribute("successMessage") != null ? request.getAttribute("successMessage") : "" %>';
    if (successMessage) {
        Swal.fire({
            icon: 'success',
            title: 'Thành công!',
            html: `
                <div class="text-center">
                    <p><strong>${successMessage}</strong></p>
                    <div class="mt-3">
                        <button class="btn btn-success me-2" onclick="window.location.href='${pageContext.request.contextPath}/admin/allcourses'">
                            <i class="bi bi-list-ul me-1"></i> Xem tất cả khoá học
                        </button>
                        <button class="btn btn-outline-secondary" onclick="Swal.close()">
                            <i class="bi bi-plus-circle me-1"></i> Ở lại trang này
                        </button>
                    </div>
                </div>
            `,
            showConfirmButton: false,
            showCloseButton: true
        });
    }

    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.has('success')) {
        const isEdit = ${isEdit};
        Swal.fire({
            icon: 'success',
            title: 'Thành công!',
            html: `
                <div class="text-center">
                    <p><strong>${isEdit ? 'Cập nhật khoá học thành công!' : 'Tạo khoá học mới thành công!'}</strong></p>
                    <div class="mt-3">
                        <button class="btn btn-success me-2" onclick="window.location.href='${pageContext.request.contextPath}/admin/allcourses'">
                            <i class="bi bi-list-ul me-1"></i> Xem tất cả khoá học
                        </button>
                        <button class="btn btn-outline-secondary" onclick="Swal.close()">
                            <i class="bi bi-plus-circle me-1"></i> Ở lại trang này
                        </button>
                    </div>
                </div>
            `,
            showConfirmButton: false,
            showCloseButton: true
        });
        
        const newUrl = window.location.pathname + window.location.search.replace(/[?&]success=[^&]*(&|$)/, '').replace(/[?&]$/, '');
        window.history.replaceState({}, document.title, newUrl);
    }
});
</script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style scoped>
.cf-wrap {
    min-height: 100vh;
    background: #eef5f1;
    display: grid;
    place-items: start center;
    padding: 16px;
}
.cf-shell {
    width: min(1040px, 96vw);
}

.cf-top {
    position: sticky;
    top: 0;
    z-index: 10;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    width: min(1040px, 96vw);
    padding: 12px 14px;
    margin-bottom: 12px;
    background: #0f4a31;
    color: #eaf7ef;
    border: 1px solid rgba(255, 255, 255, 0.08);
    border-radius: 12px;
    box-shadow: 0 10px 22px rgba(15, 74, 49, 0.16);
}
.cf-title {
    margin: 0;
    font-weight: 900;
    font-size: 25px;
    display: flex;
    align-items: center;
    color: #ffffff;
}
.cf-actions {
    display: flex;
    gap: 8px;
}

/* Grid */
.grid-2 {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
}
.gap-12 {
    gap: 12px;
}
.mt-12 {
    margin-top: 12px;
}
.mt-8 {
    margin-top: 8px;
}
.my-3 {
    margin-top: 12px;
    margin-bottom: 12px;
}

.card {
    background: #ffffff;
    border: 1px solid #e5e7eb;
    border-radius: 14px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.04);
}
.card-body {
    padding: 14px;
}
.span-2 {
    grid-column: 1 / -1;
}

.label {
    font-weight: 800;
    color: #145a3a;
    margin-bottom: 6px;
    display: block;
}
.req {
    color: #ef4444;
    margin-left: 4px;
}
.input,
.select {
    width: 100%;
    padding: 10px 12px;
    background: #ffffff;
    border: 1px solid #e5e7eb;
    border-radius: 10px;
    outline: none;
    color: #0f172a;
    font-family: inherit;
    font-size: inherit;
}
.input:focus,
.select:focus {
    border-color: #a7f3d0;
    box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.18);
}
.input.error,
.select.error {
    border-color: #ef4444;
}
.text-end {
    text-align: end;
}
.select {
    appearance: none;
    background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='18' height='18' viewBox='0 0 24 24' fill='none' stroke='%236b7280' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'/%3E%3C/svg%3E");
    background-repeat: no-repeat;
    background-position: right 10px center;
    padding-right: 36px;
}

.radios {
    display: flex;
    gap: 12px;
    margin-top: 4px;
}
.radio {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 10px;
    border: 1px solid #e5e7eb;
    border-radius: 999px;
    background: #ffffff;
    cursor: pointer;
}
.radio input {
    accent-color: #22c55e;
}

.err {
    color: #b91c1c;
    font-size: 0.9rem;
    margin-top: 6px;
}
.warn {
    color: #b45309;
    font-size: 0.9rem;
    margin-top: 6px;
}
.hint {
    color: #6b7280;
    font-size: 0.8rem;
    margin-top: 4px;
    display: block;
}

.preview {
    aspect-ratio: 16/9;
    border: 1px dashed #cbd5e1;
    border-radius: 12px;
    background: #f8fafc;
    display: grid;
    place-items: center;
    overflow: hidden;
}
.preview img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}
.preview-empty {
    color: #94a3b8;
    font-size: 2rem;
}

.btn {
    border-radius: 10px;
    padding: 10px 14px;
    font-weight: 800;
    border: 1px solid transparent;
    cursor: pointer;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    font-family: inherit;
    font-size: inherit;
}
.btn-success {
    background: #16a34a;
    color: white;
    border-color: #16a34a;
}
.btn-success:hover:not(:disabled) {
    background: #15803d;
    border-color: #15803d;
}
.btn-success:disabled {
    background: #9ca3af;
    border-color: #9ca3af;
    cursor: not-allowed;
}
.btn-danger {
    background: #dc2626;
    color: white;
    border-color: #dc2626;
}
.btn-danger:hover:not(:disabled) {
    background: #b91c1c;
    border-color: #b91c1c;
}
.btn-danger:disabled {
    background: #9ca3af;
    border-color: #9ca3af;
    cursor: not-allowed;
}
.btn-ghost {
    background: #ffffff;
    color: #145a3a;
    border: 1px solid #cfeede;
}
.btn-ghost:hover {
    background: #f6fff9;
}
.alert {
    margin-top: 8px;
    background: #fff3cd;
    border: 1px solid #ffe69c;
    color: #664d03;
    border-radius: 12px;
    padding: 10px 12px;
}

@media (max-width: 992px) {
    .grid-2 {
        grid-template-columns: 1fr;
    }
    .span-2 {
        grid-column: auto;
    }
    .cf-top {
        border-radius: 10px;
        flex-direction: column;
        align-items: stretch;
    }
    .cf-actions {
        justify-content: flex-end;
    }
}
</style>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>