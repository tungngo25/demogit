// ================================
// Xử lý hiển thị menu tài khoản
// ================================
const loginLink = document.getElementById('loginLink');
const accountDropdown = document.getElementById('accountDropdown');

if (loginLink && accountDropdown) {
  loginLink.addEventListener('mouseenter', () => {
    accountDropdown.style.display = 'block';
  });
  loginLink.addEventListener('mouseleave', () => {
    accountDropdown.style.display = 'none';
  });
  accountDropdown.addEventListener('mouseenter', () => {
    accountDropdown.style.display = 'block';
  });
  accountDropdown.addEventListener('mouseleave', () => {
    accountDropdown.style.display = 'none';
  });
}
