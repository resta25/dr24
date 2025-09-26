<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
* {font-family: "Noto Sans KR", sans-serif;}
/* .form {background: #000;} */
.pointColor {color: #fff600;}

.container {position: relative;}
.video-box {position: absolute; top: 35%; left: 7%; width: 45%;}
#location {border-radius: 1em;}
.question-box {position: absolute; bottom: 1%; left: 50%; transform: translateX(-50%); width: 90%; background: #000; border: 2px solid #2a2a2a; padding: 2% 0; text-align: center; display: flex; align-items: center; gap: 8%; justify-content: center; border-radius: 1.5em;}
.question-box .arrow-icon {width: 5%; display: block;}
.question-box .arrow-icon img {width: 100%;}
.question-box .q-txt {font-size: 180%; color: #fff;}

/* db영역 */
.form-inner {padding: 5% 5% 10%; background: linear-gradient(90deg,#141414 10%, #1c1c1c 50%, #1d1d1d 100%)}
.formContents {background: #fff; border-radius: 1em; padding: 8% 5%;}
.form .user-info {display: flex; flex-flow: row wrap; gap: 2%; width: 90%; margin: 0 auto;}
.form .user-info input {background: #fff; border: 1px solid #aeaeae; padding: 3%; font-size: 150%; border-radius: 0.8em;}
.form .user-info input:nth-of-type(1),
.form .user-info input:nth-of-type(2) {width: 49%; margin-bottom: 2%;}

.form .agBox {margin: 3% auto; width: 100%;}
.form input[type="submit"] {color: #fff600; font-weight: 700; background: #e01710; border: none; font-size: 250%; padding: 2% 0; border-radius: 0.5em; width: 90%; cursor: pointer;}
.form .description {padding-top: 3%;}

@media screen and (max-width: 480px){
    .question-box .q-txt {font-size: 130%;}
    .form .user-info input {border-radius: 0.5em;}
}
@media screen and (max-width: 395px){ 

}
@media screen and (max-width: 375px){

}
</style>
<div id="wrap">
    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_00.jpg"></div>

            <div class="container">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                <div class="video-box"><video id="location" playsinline au muted loop src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video></div>
                <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
                <div class="question-box">
                    <span class="arrow-icon"><img src="//static.resta.co.kr/event/v_${eventSeq}/arrow_icon.png"></span>
                    <span class="q-txt"><span class="pointColor">이름과 연락처를 입력해주시면</span><br>혜택 신청이 완료됩니다.</span>
                    <span class="arrow-icon"><img src="//static.resta.co.kr/event/v_${eventSeq}/arrow_icon.png"></span>
                </div>
            </div>

            <div class="form-inner">
                <div class="formContents">
                    <div class="user-info">
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="성함">
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호 ('-'제외)">
                    </div>
    
                    <div class="agBox">
                        <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                    </div>
                    <div class="agreement">
                        <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;"  target="_blank">개인정보 처리방침</a></div>
                        <h3>개인정보처리방침</h3>
                        <ol>
                            <li>개인정보 수집주체 : ${resVo.agent}</li>
                            <li>개인정보 수집항목 : ${resVo.objectItems}</li>
                            <li>개인정보 수집 및 이용목적 : ${resVo.agent}에서 ${resVo.objectName} 상담활용(문자)</li>
                            <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>
                        </ol><br/>
                        <h3>개인정보 취급 위탁</h3>
                        <ol>
                            <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                            <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                            <br/>
                            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                        </ol>
                    </div> 
    
                    <div class="submit"><input type="submit" onclick="fnForm('form-1')" value="체험 신청"/></div>
                    
                    <div class="description">
                        <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일까지")?></p>
                        <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                        <span>대상 : ${resVo.target} </span>
                    </div>
                </div>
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
    $(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		// if (!selectedRadio1) {
		// 	alert("설문 항목을 선택해 주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		// }

		// let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		// if (!selectedRadio2) {
		// 	alert("설문 항목을 선택해 주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		// }
		
		// let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`);
		// if (!selectedRadio3) {
		// 	alert("설문 항목을 선택해 주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
		// }
		
		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			// ,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>
