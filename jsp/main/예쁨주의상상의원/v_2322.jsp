<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard';
    font-weight: 100;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Thin.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Thin.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Thin.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 200;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraLight.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraLight.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraLight.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 300;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Light.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Light.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Light.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 400;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 500;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Medium.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Medium.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Medium.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 600;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 700;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 800;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraBold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraBold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraBold.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 900;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Black.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Black.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Black.otf') format('opentype');
}
@font-face {
  font-family: 'Freesentation';
  font-weight: 700;
  font-style: normal;
  font-display: swap;
  src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Freesentation/Freesentation-7Bold.woff2') format('woff2'),
       url('https://cdn.jsdelivr.net/gh/fonts-archive/Freesentation/Freesentation-7Bold.woff') format('woff'),
       url('https://cdn.jsdelivr.net/gh/fonts-archive/Freesentation/Freesentation-7Bold.otf') format('opentype'),
       url('https://cdn.jsdelivr.net/gh/fonts-archive/Freesentation/Freesentation-7Bold.ttf') format('truetype');
}
* {box-sizing: border-box;}
#wrap {font-family: 'Pretendard'; background: #fff; overflow: hidden;}
.formContents {padding: 0 ; background: #ebeae3;}
.formContents > .img-area {margin-bottom: 5%;}
.formContents .question {font-size: 335%; font-weight: 700; text-align: center; font-family: 'Freesentation'; letter-spacing: -1.54px;}
.formContents .question_box {line-height: 1; color: #151515; background-color: #f5f5f5; padding: 7.2% 7.3% 3.8%;;}
.formContents .question_box .q_select {display: flex; justify-content: center; gap: 4%; padding: 2.9% 4.5% 7.5%; font-size: 245%;}
.formContents .question_box label {text-align: center; font-size: 90%; font-family: 'Pretendard'; }
.font-red {color: #fe0000;}

.db-box {padding: 6.5% 8.6% 4.3%;}
.user_box {display: flex ; flex-flow: row wrap; width: 100%; justify-content: space-between; row-gap: 0.8rem;}
.formContents .user_info {display: flex; align-items: center; gap: 1rem; width: 49%; background-color: #fff; border-radius: 10px; border: solid 1px #ccc; background-color: #fff; height: 72px;}
.formContents .user_info:nth-of-type(3) {width: 100%;}
.formContents .user_info .title {font-size: 245%; display: block; flex-shrink: 0; margin: 0; font-family: 'Pretendard'; letter-spacing: 3px; font-weight: 800; color: #000f6d;}
.formContents .user_info input {text-align: center; font-family: 'Pretendard';}
.formContents .user_info input::placeholder {font-size: 100%; font-weight: 500; letter-spacing: -0.6px; color: #a1a1a1; font-weight: 500;}
.form .inp {height: auto; font-size: 190%; padding: 3.9% 0;}
.formContents .user-bottom .user_info input {width: 90%;}

.form .agBox {margin: 3% auto; font-size: 80%;}

.form input[type="checkbox"] + span, .form input[type="radio"] + span {font-weight: 700; font-family: 'Freesentation';}

/* 이벤트기간, 안심문구, 대상 */
.form .description {text-align: center; padding-bottom: 0%;}
.form .description p {margin: 0; padding: 0;}
.form .description p,
.form .description span,
.form .description .ad_txt {font-size: 80%; margin: 1% auto;}

/* 실시간 신청 현황 */
.subscribe-wrap {background-color:#130f07; padding: 5% 3%;}
.subscribe-box {background: #e8e8e8; padding: 3% 3%; border-radius: 1em;}
.subscribe-title {text-align: center; font-size: 200%; font-weight: 700; padding-bottom: 2%;}
.subscribe {height: 180px; overflow: hidden; padding: 2% 5%; border-radius: 1em;}
.subscribe .content {padding: 0; display: flex;  border-bottom: 1px solid #ccc; margin: 1% 0; justify-content: space-between;}
.subscribe .content > div {margin-right: 8%;}
.subscribe .content > div:last-child {margin-right: 0;}


@media screen and (max-width: 720px){
    .count {font-size: 230%;}
}
@media screen and (max-width: 640px) {
    .form .submit input[type="image"] {
        width: 100%;
    }
}
@media screen and (max-width: 580px){
    .formContents .question_box label {font-size: 100%;}
    .formContents .user_info {padding: 7px 14px; height: 50px;}
    .count {font-size: 180%;}
    .formContents .question {font-size: 205%;}
    .formContents .question_box .q_select {font-size: 150%;}
    .form .inp {font-size: 170%;}
    /* .formContents .question_box {font-size: 60%;} */
    .formContents .question_box .q_select {margin: 3.2% 0 0%;}
    .form input[type="checkbox"] + span, .form input[type="radio"] + span {padding: 0 4px 0 20px;}
    #result1, #result2 {font-size: 100%; bottom: 15%; left: 10%;}
    .formContents .user_info input {padding: 0;}
    .formContents .user_info input::placeholder {font-size: 100%;}
    /* .form .description {font-size: 150%;} */
    .formContents .question_box {padding: 7.2% 6.3% 3.8%;}
}
@media screen and (max-width: 480px){
    .formContents .question {font-size: 185%;}
    .formContents .question_box .q_select {margin: 3.2% 0 0%; padding: 2.9% 0% 7.5%;}
    .form input[type="checkbox"] + span, .form input[type="radio"] + span {padding: 0 4px 0 20px;}
}
@media screen and (max-width: 430px){
    .q_select {font-size: 1.4em;}
    .timer_box {font-size: 1.4em;}
    .formContents .user_info .title {font-size: 120%;}
    .count {top: 37%; font-size: 150%;}
    .formContents .user_box {padding: 0; row-gap: 0.4rem;}
    .formContents .user_info {gap: 0.5rem; width: 49%;}
    .subscribe .content > div {margin-right: 0;}
}
@media screen and (max-width: 395px){
    .timer_box span {top: 13%;}
}

@media screen and (max-width: 375px){
    .timer_box span {top: 18%;}
    .subscribe.roll {height: 115px;}
}
</style>
<div id="wrap"> 
    <div class="img-container"><div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div></div>
    <div class="img-container"><div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div></div>
    <div class="img-container"><div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div></div>
    
    <div class="form">
        <form id="form-1" method="POST"  accept-charset="utf-8">
            <div class="formContents">
                <div class="question_box">
                    <div class="question">Q. 감량을 <span class="font-red">원하는 부위</span>를 선택해주세요</div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="뱃살"><span>뱃살</span></label>
                        <label><input type="radio" name="tadd1" value="팔뚝살"><span>팔뚝살</span></label>
                        <label><input type="radio" name="tadd1" value="허벅지살"><span>허벅지살</span></label>
                        <label><input type="radio" name="tadd1" value="기타"><span>기타</span></label>
                    </div>

                    <div class="user_box">
                        <div class="user_info">
                            <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름"> <!-- 이름 -->
                        </div>
                        <div class="user_info">
                            <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이"> <!-- 나이 -->
                        </div>
                        <div class="user_info">
                            <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처"> <!-- 연락처 -->
                        </div>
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
                        <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png">
                    </div>
    
                    <div class="description">
                        <p id="event-period"></p>
                        <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                        <span>대상 : ${resVo.target}</span>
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
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`);
	});
    
    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector('input[name="tadd1"]:checked');
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}
	
		/*
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`).value;
		procForm.querySelector("input[name='add2']").value = selectedRadio2;
		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
		procForm.querySelector("input[name='add3']").value = selectedRadio3;
		*/
		
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			, 'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>