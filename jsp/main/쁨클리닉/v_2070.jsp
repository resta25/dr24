<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
* {box-sizing: border-box; font-family: 'Noto Sans KR', sans-serif;}
#wrap {font-family: 'noto sans kr'; background: #ddf5dd;}
.hide{display:none;}

/* 설문영역 */
.form .q_select {padding: 5% 0; display: flex; justify-content: center; background: #ddf5dd; gap: 5%;}
.form .q_select label {}
.form .q_select label span {font-size: 150%; color: #4c5d27; font-weight: 700;}
.form .q_select label span::before {border-radius: 0; border-color: #626262; background: #fff;}

/* db단 영역 */
.form .page[data-value="1"]{padding: 5% 0; background: #ddf5dd;}
.form .input_box {padding: 0 10%;}
.form .input_box .input_row {border: solid 1px #4c5d27; background-color: #fff; padding: 3% 0; text-align: center; border-radius: 0.5em; display: flex; align-items: center; margin-bottom: 2%;}
.form .input_box .input_row .title {font-size: 150%; color: #4c5d27; font-weight: 700; display: block; width: 25%;}
.form .input_box .input_row input {font-size: 150%; }

.form .submit {width: 100%;}
.form .submit input[type="image"] {width: 40%;}

@media screen and (max-width: 768px){
}

@media screen and (max-width: 430px){
    .form .input_box .input_row input,
    .form .input_box .input_row .title {font-size: 120%;}
}

@media screen and (max-width: 393px){
}


</style>

<div id="wrap">
    <div class="container">
        <video id="location1" playsinline="" muted="" loop="" src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
        <script>setTimeout(function(){ $('#location1').trigger('play'); },500);</script>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
    </div>

	<div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

            <section class="page" data-value="1">
                <div class="input_box">
                    <label class="input_row">
                        <span class="title">이름</span>
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="성함을 입력해주세요">
                    </label>
                    <label class="input_row">
                        <span class="title">나이</span>
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이를 입력해주세요">
                    </label>
                    <label class="input_row">
                        <span class="title">연락처</span>
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
                    </label>
                </div>
                <div class="agBox">
                    <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                </div>
                <div class="agreement">
                    <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;"  target="_blank">개인정보 처리방침</a></div>
                    <h3>개인정보처리방침</h3>
                    <ol>
                        <li>개인정보 수집주체 : ${resVo.agent}</li>
                        <li>개인정보 수집항목 : ${resVo.objectItems}</li>
                        <li>개인정보 수집 및 이용목적 : ${resVo.agent}에서 ${resVo.objectName} 상담활용(전화,문자)</li>
                        <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>
                    </ol><br/>
                    <h3>개인정보 취급 위탁</h3>
                    <ol>
                        <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                        <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                        <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                    </ol>
                </div>
                <div class="submit">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
                </div>

                <div class="description">
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를<br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <p id="event-period"></p>
                    <span>대상 :  ${resVo.target}</span>
                </div>
            </section>
            <div class="subscribe_container">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.jpg"></div>
                <div class="subscribe" data-limit="10"></div>
            </div>
            <input type="hidden" id="branch" 		name="branch" value="${resVo.branch}"/>
			<input type="hidden" id="eventSeq" 		name="eventSeq" value="${resVo.eventSeq}"/>
			<input type="hidden" id="site" 			name="site" value="${site}"/>
			<input type="hidden" id="media" 		name="media" value="${media}"/>
			<input type="hidden" id="interlock" 	name="interlock" value="${resVo.interlock}"/>
			<input type="hidden" id="checkAgeMin" 	name="checkAgeMin" value="${resVo.checkAgeMin}"/>
			<input type="hidden" id="checkAgeMax" 	name="checkAgeMax" value="${resVo.checkAgeMax}"/>
			<input type="hidden" id="checkGender" 	name="checkGender" value="${resVo.checkGender}"/>
			<input type="hidden" id="add1" 			name="add1" value=""/>
			<input type="hidden" id="add2" 			name="add2" value=""/>
			<input type="hidden" id="add3" 			name="add3" value=""/>
			<input type="hidden" id="add4" 			name="add4" value=""/>
			<input type="hidden" id="add5" 			name="add5" value=""/>
			<input type="hidden" id="add6" 			name="add6" value=""/>

			<input type="hidden" id="agent" 		name="agent" 		value="${resVo.agent}"/>
			<input type="hidden" id="objectItems" 	name="objectItems" 	value="${resVo.objectItems}"/>
			<input type="hidden" id="objectName" 	name="objectName" 	value="${resVo.objectName}"/>
		</form>
	</div>

    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`);
	});

    // 댓글 더보기
    function returnComment(resultData, meoreData){
        var today = new Date();   
            var month = today.getMonth() + 1;
            var dateNum;
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '</div>';
                
                $(obj).append(html);
            }
            if(meoreData > 10) {
                $(obj).append('<button type="button" class="btn_moreSubscribe">댓글 더보기 &raquo;</button>');	
            }
        });
    }

    //페이지 이동 함수
    $(".q_select input[name*=add]").on("change", function () {
        // 현재 선택된 섹션 찾기
        let currentSection = $(this).closest(".page");
        let nextSection = currentSection.next(".page");

        if (nextSection.length) {
            // 현재 섹션 숨기기
            currentSection.addClass("hide");

            // 다음 섹션 표시
            nextSection.removeClass("hide");

            // 부드러운 스크롤 이동
            $("html, body").animate({
                scrollTop: nextSection.offset().top
            }, 500);
        }
    });

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		// if (!selectedRadio1) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		// }
	
		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			// ,'add1': '설문'
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}

</script>