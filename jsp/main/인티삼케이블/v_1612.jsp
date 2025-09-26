<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
#wrap {font-family: 'noto serif'; background: #fff;} 
/* 고정버튼 */
.fixed {position: fixed; z-index: 9; bottom: 0%; cursor: pointer;}

/* 하단 form-inner */
.form_inner {background: #d9f1f3; padding: 3.75rem 4rem 3.9375rem;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {}
.formGroup .user_info {display: flex; align-items: center; margin-bottom: 1.2rem;}
.legend {padding-bottom: 0.8125rem; font-weight: 700;font-size: 1.5rem; width: 20%;}
/* .legend::after {display: inline-block; content: '*'; color: #22ab41; position: relative; top: -2px; left: 2px;} */
.formGroup .user_info input {padding: 1.625rem 0 1.6875rem 1.5rem; background-color: #fff; font-size: 1.25rem; width: 100%;}
.formGroup .user_info input::placeholder{color: #7c7c7c;}

.question_box {}
.question_box .question {font-size: 2rem; letter-spacing: -1px; font-weight: 500;}
.question_box .q_select {display: flex; justify-content: space-between; padding-left: 5%; margin: 3% 0;}
.question_box .q_select label {width: 24%;}
.question_box .q_select label img {width: 100%;}


/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {}

/* 타이머 */
.img-container {position: relative;}
.timer_box {position: absolute; top: 12%; left: 50%; transform: translateX(-50%); width: 100%; padding: 0 2.375rem; box-sizing: border-box;}
.timer_box span {position: absolute; top: 18%; color: #fff; font-size: 5rem; font-weight: 700;}
#day {left: 20.2%;}
#hour {left: 36.5%;}
#minute {left: 52.5%;}
#second {left: 68.2%;}

/* 슬라이드 */
.swiper-wrapper {padding-bottom: 5.4375rem;}
.swiper-slide img {width: 100%;}

/* 질문 박스 영역 */
.qna_box {padding: 1.8125rem 1.9375rem; background: #f1f1f1;}
.qna_box .qna_inner {background: #fff; padding: 1.375rem; border-radius: 1rem; border: solid 1px #e5e5e5;}
.qna_box .qna_content {}
.qna_box .qna_content .question {}
.qna_box .qna_content .question img {width: 100%;}
.qna_box .qna_content .answer {display: none;}
.qna_box .qna_content .answer img {width: 100%;}

/* submit */
.form .submit {width: 95%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

/* 실시간 신청 현황 */
.subscribe_container {background: #fff; padding: 1.5625rem 1.5625rem 1.625rem;}
.subscribe_bg {background-color:#e8e8e8; padding: 2.125rem 1.375rem 4.5rem; border-radius: 1.875rem;}
.subscribe_container .title {font-size: 2.2rem; text-align: center; color: #1616bc; font-weight: 500; margin-bottom: 1.6875rem;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}
.subscribe {height: 250px; overflow: hidden; padding: 1.875rem 2.5rem; background: #fff; border-radius: 1.25rem; }
.subscribe .content {display: flex; justify-content: space-between; padding: 0; padding-bottom: 0.75rem; border-bottom: 1px solid rgba(28, 28, 28, 0.1)}
.subscribe .content:not(:last-child) {margin-bottom: 2%;}
.subscribe .content > div {margin-right: 8%; font-size: 1rem; padding: 0;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content .statusText1 {text-align: center; width: 6.75rem; border-radius: 2rem; padding: 0.375rem 0;}
.subscribe .content .statusText2 {text-align: center; width: 6.75rem; border-radius: 2rem; padding: 0.375rem 0;}
.subscribe .content .statusText1:not(.sky-bg) {background: #dccbff;}
.subscribe .content .statusText2:not(.yellow-bg) {color: #fff;background: #457eff;}
.sky-bg { background: #b4fcff;}
.yellow-bg { background: #fdff52;}


@media screen and (max-width: 430px){
    .subscribe {height: 100px; }
    .subscribe .content > div {font-size: 1.4rem;}
    .formGroup .user_info input,
    .question_box .select_box .q_select {font-size: 2rem;}
    .timer_box span {top: 22%;}
    .subscribe .content .statusText1,
    .subscribe .content .statusText2 {padding: 0.375rem 0.5rem;}
}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- include -->
<div id="wrap"> 
    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="img-area timer_box">
            <span id="day"></span>
            <span id="hour"></span>
            <span id="minute"></span>
            <span id="second"></span>
        </div>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif"></div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
            <div class="question_box">
                <div class="question">Q. 희망하는 통신사를 선택해주세요</div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="SKT"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                    <label><input type="radio" name="tadd1" value="LG"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                    <label><input type="radio" name="tadd1" value="KT"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                    <label><input type="radio" name="tadd1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
                </div>
            </div>
			<div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required value="" autocomplete="off" placeholder="이름을 입력해주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" value="" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
                </div>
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


            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
        
            <div class="description">
                <p>이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target">대상 : </span>
            </div>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
		<input type="hidden" id="branch" 		name="branch" value="${resVo.branch}"/>
		<input type="hidden" id="eventSeq" 		name="eventSeq" value="${resVo.eventSeq}"/>
		<input type="hidden" id="site" 			name="site" value="${site}"/>
		<input type="hidden" id="media" 		name="site" value="${media}"/>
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
    </form>
	</div>

    <div class="subscribe_container">
        <div class="subscribe_bg">
            <div class="title">실시간 신청현황</div>
            <div class="subscribe" data-limit="10"></div>
        </div>
    </div>

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>

        <div class="form">
        <form id="form-2" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
            <div class="question_box">
                <div class="question">Q. 희망하는 통신사를 선택해주세요</div>
                <div class="q_select">
                    <label><input type="radio" name="add1" value="SKT"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                    <label><input type="radio" name="add1" value="LG"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                    <label><input type="radio" name="add1" value="KT"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                    <label><input type="radio" name="add1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
                </div>
            </div>
			<div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required value="" autocomplete="off" placeholder="이름을 입력해주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" value="" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
                </div>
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


            <div class="submit"><input type="image" onclick="fnForm('form-2');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
        
            <div class="description">
                <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span>대상 : ${resVo.target}</span>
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
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div> -->
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function(){
	    initDate();/* 기간항목 start */
	    
	    blockSourceView();//드래그, 우클릭 방지
	});

    // 한달 타이머
    function remainedTime() {
        var now = new Date();
        var end = new Date(now.getFullYear(),now.getMonth(),now.getDate());
        var open = new Date(now.getFullYear(),now.getMonth()+1,1);
    
        var nt = now.getTime();
        var ot = open.getTime();
        var et = end.getTime();
    
        sec = parseInt(ot - nt) / 1000;
        day = parseInt(sec / 60 / 60 / 24);
        sec = (sec - (day * 60 * 60 * 24));
        hour = parseInt(sec / 60 / 60);
        sec = (sec - (hour * 60 * 60));
        min = parseInt(sec / 60);
        sec = parseInt(sec - (min * 60));

        if (day < 10) {day = "0" + day;}
        if (hour < 10) {hour = "0" + hour;}
        if (min < 10) {min = "0" + min;}
        if (sec < 10) {sec = "0" + sec;}

        $("#day").html(day);
        $("#hour").html(hour);
        $("#minute").html(min);
        $("#second").html(sec);
    }
    setInterval(remainedTime, 1000);
	
    //설문 클릭시 이미지 on/off
    $('input[name*="tadd"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });
	
	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		
		/* form id로 proc */
		let procForm = document.getElementById(formId);

		let selectedRadio1 = procForm.querySelector('input[name="tadd1"]:checked');
		if (!selectedRadio1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

		// 필수값 체크 항목
		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}

</script>