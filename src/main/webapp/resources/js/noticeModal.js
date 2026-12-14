document.addEventListener("DOMContentLoaded", function(){
	var modal = document.getElementById("noticeModal");
	if(!modal){
		return;
	}

	var title = document.getElementById("noticeModalTitle");
	var body = document.getElementById("noticeModalBody");
	var yesBtn = document.getElementById("noticeModalYes");
	var noBtn = document.getElementById("noticeModalNo");

	function closeModal(){
		modal.hidden = true;
		if(yesBtn){
			yesBtn.hidden = true;
		}
		if(noBtn){
			noBtn.hidden = true;
		}
	}

	var closers = modal.querySelectorAll("[data-notice-close]");
	for(var i = 0; i < closers.length; i++){
		closers[i].addEventListener("click", closeModal);
	}

	var source = document.getElementById("noticeModalMsg");
	if(source){
		title.textContent = "\uC548\uB0B4";
		body.textContent = source.value.replace(/\\n/g, "\n");
		modal.hidden = false;
	}

	var soonItems = document.querySelectorAll("[data-ready-soon]");
	for(var j = 0; j < soonItems.length; j++){
		soonItems[j].addEventListener("click", function(e){
			e.preventDefault();
			title.textContent = "\uC548\uB0B4";
			body.textContent = "\uC900\uBE44 \uC911\uC778 \uAE30\uB2A5\uC785\uB2C8\uB2E4.";
			closeModal();
			modal.hidden = false;
		});
	}

	function bindDeleteConfirm(buttonId, message){
		var deleteBtn = document.getElementById(buttonId);
		if(!deleteBtn || !yesBtn){
			return;
		}
		deleteBtn.addEventListener("click", function(e){
			if(deleteBtn.getAttribute("data-confirmed") === "Y"){
				deleteBtn.removeAttribute("data-confirmed");
				return;
			}
			e.preventDefault();
			title.textContent = "\uC548\uB0B4";
			body.textContent = message;
			noBtn.hidden = false;
			yesBtn.hidden = false;
			modal.hidden = false;
			yesBtn.onclick = function(){
				deleteBtn.setAttribute("data-confirmed", "Y");
				closeModal();
				deleteBtn.click();
			};
		});
	}

	bindDeleteConfirm("closetDeleteBtn", "\uD574\uB2F9 \uC2A4\uD0C0\uC77C\uC744 \uC0AD\uC81C\uD558\uC2DC\uACA0\uC2B5\uB2C8\uAE4C?");
	bindDeleteConfirm("patchNoteDeleteBtn", "\uD574\uB2F9 \uD328\uCE58\uB178\uD2B8\uB97C \uC0AD\uC81C\uD558\uC2DC\uACA0\uC2B5\uB2C8\uAE4C?");
});
