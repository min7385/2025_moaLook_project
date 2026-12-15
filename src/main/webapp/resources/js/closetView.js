// 2026.12.4 선택한 칩만 주소에 넣고 다시 조회
(function () {
	var params = new URLSearchParams(location.search);
	var listPath = (typeof closetListPath !== 'undefined' && closetListPath) ? closetListPath : '/closetView';
	function paint(group) {
		var values = params.getAll(group);
		var links = document.querySelectorAll('[data-group="' + group + '"]');
		for (var i = 0; i < links.length; i++) {
			var link = links[i];
			var value = link.getAttribute('data-value');
			var on = value ? values.indexOf(value) >= 0 : values.length === 0;
			link.className = 'btn btn-sm rounded-pill ' + (on ? 'btn-dark' : 'btn-outline-dark');
			link.onclick = function () {
				var next = new URLSearchParams(location.search);
				var name = this.getAttribute('data-group');
				var picked = this.getAttribute('data-value');
				var current = next.getAll(name);
				next.delete(name);
				next.set('curPage', '1');
				if (picked) {
					var exists = false;
					for (var j = 0; j < current.length; j++) {
						if (current[j] === picked) exists = true;
						else next.append(name, current[j]);
					}
					if (!exists) next.append(name, picked);
				}
				location.href = contextPath + listPath + '?' + next.toString();
				return false;
			};
		}
	}
	paint('season');
	paint('styleType');

	// 좋아요만 칩은 JSP href로 토글 (JS 캐시/미적용이어도 동작)
})();
