/**
 * 
 */
$(document).ready(function(){
    let signup = $(".links").find("li").find("#signup") ; 
    let signin = $(".links").find("li").find("#signin") ;
    let reset  = $(".links").find("li").find("#reset")  ; 
    let name_input = $("form").find(".input__block").find("#name");
    let signin_btn  = $("form").find(".signin__btn");
    
    let form = $("form");
    let below = $(".form-floating");

    function shiftBelow(up){
      if(up){
        below.css("margin-top", "-" + name_input.outerHeight() + "px");
      }else{
        below.css("margin-top", "");
      }
    }

    shiftBelow(true);

    // 2026.12.7 로그인 실패 문구를 입력칸 안내로 표시
    let loginMsg = $("#loginMsg");
    if(loginMsg.length){
      let input = document.getElementById(loginMsg.attr("data-target"));
      if(input){
        input.setCustomValidity(loginMsg.val());
        input.reportValidity();
        $(input).one("input", function(){
          this.setCustomValidity("");
        });
      }
    }
  
    //----------- sign up ---------------------
    signup.on("click",function(e){
      e.preventDefault();
      $(this).parent().parent().siblings("h1").text("회원가입");
      $(this).parent().css("opacity","1").addClass("active");
      $(this).parent().siblings().css("opacity",".6").removeClass("active");
      name_input.removeClass("is-hidden").prop("disabled", false);
      shiftBelow(false);
      signin_btn.text("회원가입");
      
      // form 태그 동적으로 변경
      form.attr("action", contextPath + "/registDo");
    });
    
  
   //----------- sign in ---------------------
   signin.on("click",function(e){
      e.preventDefault();
      $(this).parent().parent().siblings("h1").text("로그인");
      $(this).parent().css("opacity","1").addClass("active");
      $(this).parent().siblings().css("opacity",".6").removeClass("active");
      name_input.addClass("is-hidden").prop("disabled", true);
      shiftBelow(true);
      signin_btn.text("로그인");
      
      // form 태그 동적으로 변경
      form.attr("action", contextPath + "/loginDo");
   });
   
   //----------- reset ---------------------
   reset.on("click",function(e){
     e.preventDefault();
     $(this).parent().parent().siblings("form")
     .find(".input__block").find(".input").val("");
   })
});