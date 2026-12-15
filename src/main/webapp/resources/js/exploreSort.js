// 둘러보기 정렬 콤보
(function () {
	var select = document.getElementById('exploreSortType');
	if (!select) {
		return;
	}
	select.onchange = function () {
		var next = new URLSearchParams(location.search);
		next.set('curPage', '1');
		var value = this.value;
		if (value !== 'like' && value !== 'oldest') {
			value = 'latest';
		}
		next.set('sortType', value);
		var listPath = (typeof closetListPath !== 'undefined' && closetListPath) ? closetListPath : '/exploreView';
		location.href = contextPath + listPath + '?' + next.toString();
	};
})();
