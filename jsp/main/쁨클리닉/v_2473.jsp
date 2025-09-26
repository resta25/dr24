<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {overflow: hidden; background: #fff4ff; font-family: 'Pretendard';}

/* 상단 카운트영역 */
#count {position: absolute; top: 44%; transform: translateY(-50%); right: 12%; font-size: 3rem; color: #ff55e4; font-weight: 700;}

/* db 영역 */
.formContents {background: #fff4ff; padding: 0 3.5rem;}
.formContents .user_info {display: flex; align-items: center; justify-content: space-between; background: #fff; border: 1px solid #000; padding: 1rem 0 1rem 4rem; border-radius: 0.7rem;}
.formContents .user_info:not(:last-of-type) {margin-bottom: 0.5rem;}
.formContents .user_info .title {font-size: 1.8rem; font-weight: 700;}
.formContents .user_info input {font-size: 1.8rem; width: 80%;}
.formContents .user_info input::placeholder {color: #9d9d9d; font-size: 100%;}


.form .description { width: 98%; text-align: center; margin: 0 auto; padding: 0; }
.form .description p { font-weight: bold; font-size: 95%; margin: 0 auto; padding: 0.5% 0; letter-spacing: -0.5px; }

.form .description.bottom {padding: 1rem 0;}
.form .description.bottom p,
.form .description.bottom span {font-size: 0.8rem; font-weight: normal; padding: 0;}

.form .submit {width: 100%; margin: 0 auto; display: flex; gap: 2%;}
.form .submit input[type="image"] {width: 49%;}

.form .agBox {font-family: 'noto sans kr'; margin: 1.5rem auto;}

/* 실시간 신청 현황 */
.sign_wrap {width: 100%; overflow: hidden; background: #fff;}
.sign {padding: 1% 0 1.5em; display: flex; width: 100% !important; margin-right: 2.5em;}
.subscribe {background: none; display: flex; gap: 2%; padding: 0;animation: slide 30s linear infinite; flex-shrink: 0;  padding-bottom: 2em;}
.subscribe .content:last-child {border: 1px solid #ffd8ff;}
.subscribe .content {padding: 1.5em; background-color: #fff; border-radius: 0.5rem; border: 1px solid #ffd8ff; flex-shrink: 0;}
.subscribe .content .msg {font-size: 130%;}

/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}


@media screen and (max-width: 430px){
    #count {font-size: 1.5rem;}
    .formContents {padding: 0 1.5rem;}
    .formContents .user_info {padding: 0.7rem 0 0.7rem 2rem;}
    .formContents .user_info .title,
    .formContents .user_info input {font-size: 1.2rem;}
    .form .agBox {margin: 0.7rem auto;}
    .form .submit {padding: 0;}
    .form .description.top {padding-bottom: 0.4rem;}
    .form .description.bottom {padding: 0.7rem 0;}
    .form .description.bottom p, .form .description.bottom span {font-size: 0.6rem;}
}
@media screen and (max-width: 395px){
    #count {font-size: 1.3rem;}
}
</style>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard.css" type="text/css"/>
<div id="wrap">
    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">
            <div class="container">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                <div class="video-box">
                    <video id="location" playsinline loop autoplay muted src="//static.resta.co.kr/event/v_${eventSeq}/250820.mp4" type="video/mp4"></video>
                    <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
                </div>
                <div class="img-area count-box">
                    <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg">
                    <span id="count"></span>
                </div>
            </div>

            <div class="formContents">
                <div class="db-box">
                    <div class="description top">
                        <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    </div>

                    <div class="user_info">
                        <span class="title">이름</span>
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름">
                    </div>
                    <div class="user_info">
                        <span class="title">나이</span>
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                    </div>
                    <div class="user_info">
                        <span class="title">연락처</span>   
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호">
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

                <div class="submit">
                    <input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" />
                    <input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb02.png" />
                </div>

                <div class="description bottom">
                    <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일까지")?></p>
                    <span>대상 : ${resVo.target} </span>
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

    <!-- 신청자 현황 -->
    <div class="subscribe-wrap">
        <div class="subscribe_group marquee__group subscribe"></div>
    </div>

    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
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

    //댓글 마퀴
    function returnComment(resultData, meoreData){
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '</div>';
                
                $(obj).append(html);
            }
        });
    }

    //자정 기준 타이머
    $(document).ready(function () {
        var display = document.querySelector('#count');

        // 현재 시각
        var now = new Date();

        // 내일 자정 (00:00:00)
        var midnight = new Date();
        midnight.setDate(now.getDate() + 1);
        midnight.setHours(0, 0, 0, 0);

        // 남은 시간 (ms 단위)
        var remaining = midnight - now;

        startTimer(remaining, display);
    });

    // 타이머 함수
    function startTimer(duration, display) {
        var end = Date.now() + duration;

        var timerInterval = setInterval(function () {
        var remaining = end - Date.now();
            if (remaining <= 0) {
                clearInterval(timerInterval);
                display.textContent = "00 : 00 : 00";
                return;
            }
            var hours = Math.floor((remaining / (1000 * 60 * 60)) % 24);
            var minutes = Math.floor((remaining / (1000 * 60)) % 60);
            var seconds = Math.floor((remaining / 1000) % 60);

            // 10 미만일 경우 앞에 0 붙이기
            hours = hours < 10 ? "0" + hours : hours;
            minutes = minutes < 10 ? "0" + minutes : minutes;
            seconds = seconds < 10 ? "0" + seconds : seconds;

            display.textContent = hours + " : " + minutes + " : " + seconds;
        }, 1000); // 1초 간격
    }

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		// if (!selectedRadio1) {
		// 	alert("설문1 항목을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		// }
		
		// let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		// if (!selectedRadio2) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		// }

		
		// let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`);
		// if (!selectedRadio3) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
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
