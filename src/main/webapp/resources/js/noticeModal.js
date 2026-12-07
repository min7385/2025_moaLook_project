document.addEventListener("DOMContentLoaded", function(){
	var source = document.getElementById("noticeModalMsg");
	var modal = document.getElementById("noticeModal");
	if(!source || !modal){
		return;
	}

	document.getElementById("noticeModalTitle").textContent = "\uC548\uB0B4";
	var body = document.getElementById("noticeModalBody");
	body.textContent = source.value.replace(/\\n/g, "\n");
	modal.hidden = false;

	var closers = modal.querySelectorAll("[data-notice-close]");
	for(var i = 0; i < closers.length; i++){
		closers[i].addEventListener("click", function(){
			modal.hidden = true;
		});
	}
});
