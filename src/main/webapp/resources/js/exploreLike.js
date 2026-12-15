// 둘러보기 좋아요 토글
(function () {
	var buttons = document.querySelectorAll('.closet-like-btn');
	for (var i = 0; i < buttons.length; i++) {
		buttons[i].onclick = function (e) {
			e.preventDefault();
			e.stopPropagation();
			var btn = this;
			if (btn.getAttribute('data-busy') === '1') {
				return;
			}
			var closetNo = btn.getAttribute('data-closet-no');
			btn.setAttribute('data-busy', '1');
			var xhr = new XMLHttpRequest();
			xhr.open('POST', contextPath + '/closetLikeDo?closetNo=' + encodeURIComponent(closetNo), true);
			xhr.onreadystatechange = function () {
				if (xhr.readyState !== 4) {
					return;
				}
				btn.setAttribute('data-busy', '0');
				var body = (xhr.responseText || '').replace(/^\s+|\s+$/g, '');
				if (xhr.status === 200 && body === 'login') {
					location.href = loginUrl;
					return;
				}
				if (xhr.status !== 200 || body.indexOf(':') < 0) {
					return;
				}
				var parts = body.split(':');
				var liked = parts[0];
				var cnt = parts[1];
				if (liked !== 'Y' && liked !== 'N') {
					return;
				}
				var icon = btn.querySelector('i');
				var cntEl = btn.querySelector('.closet-like-cnt');
				if (liked === 'Y') {
					btn.className = 'closet-like-btn is-liked';
					btn.setAttribute('aria-pressed', 'true');
					if (icon) {
						icon.className = 'bi bi-heart-fill';
					}
				} else {
					btn.className = 'closet-like-btn';
					btn.setAttribute('aria-pressed', 'false');
					if (icon) {
						icon.className = 'bi bi-heart';
					}
				}
				if (cntEl && typeof cnt !== 'undefined') {
					cntEl.textContent = cnt;
				}
			};
			xhr.send(null);
		};
	}
})();
