<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
#wrap {font-family: 'noto serif'; background: #fff;} 
/* 고정버튼 */
.fixed {position: fixed; z-index: 9; bottom: 0%; cursor: pointer;}

/* 하단 form-inner */
.form_inner {padding: 4rem 3.5rem;}

/* 시침, 초침 */
.container {position: relative;}
.clock{position: absolute; top: 45.5%; left: 9%; background-color: #434f59; transition : all 0.05s; transition-timing-function : cubic-bezier(0.1, 2.7, 0.58, 1); transform-origin : 100%;}
.hourHand{width: 7px; height: 20px; transform: translate(-50%, -50%) rotate(0deg); background: url("//static.resta.co.kr/event/v_${eventSeq}/popup_02.png") no-repeat center / 100%; transform-origin : bottom;}
.secondHand{left: 12.5%; width: 2.5%; height: 2px; transform: translate(-50%, -50%) rotate(0deg);}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {padding-top: 5%;}
.formGroup .user_info {display: flex; align-items: center; margin-bottom: 1.2rem;}
.legend {padding-bottom: 0.8125rem; font-weight: 700;font-size: 1.5rem; width: 20%;}
/* .legend::after {display: inline-block; content: '*'; color: #22ab41; position: relative; top: -2px; left: 2px;} */
.formGroup .user_info input {padding: 1.625rem 0 1.6875rem 1.5rem; background-color: #f2f2f2; font-size: 1.25rem; width: 100%;}
.formGroup .user_info input::placeholder{color: #7c7c7c;}

.question_box {}
.question_box .question {font-size: 2rem; letter-spacing: -1px; font-weight: 500;}
.question_box .q_select {display: flex; justify-content: space-between; padding-left: 5%; margin: 3% 0;}
.question_box .q_select label {width: 24%; font-size: 190%;}
.question_box .q_select label img {width: 100%;}

.form input[type="radio"] + span:before {border-radius: 0;}


/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {}

/* 타이머 */
.img-container {position: relative;}
.popup-box {position: absolute; top: 5%; left: 50%; transform: translateX(-50%); width: 80%;}
.timer_box {position: absolute; top: 35%; left: 66%; transform: translateX(-50%); width: 100%;}
.timer_box span {color: #fff; font-size: 1.7rem;}


/* 슬라이드 */
.swiper {width: 90%; margin: 0 auto;}
.swiper-wrapper {padding: 5% 0;}
.swiper-slide {text-align: center;}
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
/* .subscribe_bg {background-color:#e8e8e8; padding: 2.125rem 1.375rem 4.5rem; border-radius: 1.875rem;} */
.subscribe_bg .img-area.text {width: 70%; margin: 0 auto;}
.subscribe_container .title {font-size: 2.2rem; text-align: center; color: #1616bc; font-weight: 500; margin-bottom: 1.6875rem;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}
.subscribe {height: 380px; overflow: hidden; padding: 1.875rem 2.5rem; background: #fff; margin: 5%; padding: 0;}
.subscribe .content { background: #f3f3f3; display: flex; align-items: center; justify-content: space-between; gap: 5%; padding: 1.5% 5%; border-bottom: none;}
.subscribe .content:not(:last-child) {margin-bottom: 2%;}
.subscribe .content .add1 {width: 20%;}
.subscribe .content > div {font-size: 1.2rem; padding: 0; text-align: center;}
.subscribe .content > div:last-child {margin-right: 0; background: #fff773; text-align: center; padding: 1% 5%; font-weight: 500;}


@media screen and (max-width: 780px){
    .question_box .q_select label {font-size: 170%;}
}

@media screen and (max-width: 680px){
    .question_box .q_select label {font-size: 150%;}

}

@media screen and (max-width: 480px){
    .question_box .q_select label {font-size: 130%;}
    .form_inner {padding: 2rem 1.5rem;}
    .question_box .question {font-size: 1rem;}
    .hourHand {width: 3px; height: 8px;}
}

@media screen and (max-width: 430px){
    .subscribe {height: 180px; }
    .subscribe .content > div {font-size: 1.4rem;}
    .legend {font-size: 1rem;}
    .formGroup .user_info input {padding: 1rem 0 1rem 1rem;}
    .formGroup .user_info input,
    .question_box .select_box .q_select {font-size: 1rem;}
    .timer_box {left: 66%;}
    .timer_box span {top: 22%; font-size: 0.8rem;}
    .subscribe .content .statusText1,
    .subscribe .content .statusText2 {padding: 0.375rem 0.5rem;}
    .question_box .q_select label {font-size: 95%;}

    .subscribe .content > div {font-size: 0.8rem; padding: 0;}

}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- include -->
<div id="wrap"> 
    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.gif"></div>

        <div class="img-area popup-box">
            <img src="//static.resta.co.kr/event/v_${eventSeq}/popup_01.png">
            <!-- 시침 -->
            <div class="clock hourHand"></div>

            <div class="img-area timer_box">
                <span>
                    <span id="month"></span>월&nbsp;<span id="day"></span>일&nbsp;비밀지원금&nbsp;<span id="hour"></span>:<span id="minute"></span>:<span id="second"></span>&nbsp;남았습니다
                </span>
            </div>
        </div>
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="form_inner">
            <div class="question_box">
                <div class="question">Q. 고민인 부위를 선택해주세요</div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="이마"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                    <label><input type="radio" name="tadd1" value="정수리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                    <label><input type="radio" name="tadd1" value="옆,뒷머리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
                    <label><input type="radio" name="tadd1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_04.png"></label>
                </div>
            </div>
            <div class="question_box">
                <div class="question">Q. 본인의 연령대를 선택해주세요 </div>
                <div class="q_select">
                    <label><input type="radio" name="tadd2" value="20대"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                    <label><input type="radio" name="tadd2" value="30대"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
                    <label><input type="radio" name="tadd2" value="40대"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_07.png"></label>
                    <label><input type="radio" name="tadd2" value="50대"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_08.png"></label>
                </div>
            </div>
			<div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름을 입력해주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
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
                <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span>대상 :  ${resVo.target}</span>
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
            <input type="hidden" id="age" 			name="age" value=""/>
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

    <!-- Swiper -->
    <div class="slide-box">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
        <div class="swiper mySwiper">
            <div class="swiper-wrapper">
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_04.png"></div>
            </div>
        </div>
    </div>

    <!-- 신청자 현황 (접수중/접수완료) -->
    <div class="subscribe_bg">
        <div class="img-area text"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
        <div class="subscribe" data-limit="10"></div>
    </div>

    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
        getComment('1831'); // 댓글 관련 함수
        
    });

    function returnComment(resultData, meoreData){
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                console.log(data[v])
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '	<div class="add2">'+ data[v].add2 +'</div>';
                    html += '	<div class="name">'+ data[v].name + '</div>';
                    html += '	<div class="add1">'+ data[v].add1 + '</div>';
                    html += '    <div class="text">' + '신청완료' + '</div>'; 
                    html += '</div>';
                $(obj).append(html);
            }
        });
        
    }
    
    setInterval(function(){
        $('.subscribe .content:first').slideUp(function(){
            $(this).show().parent().append(this)
        })
    },2000);
    
    //설문 클릭시 이미지 on/off
    $('input[name*="tadd"], input[name*="tage"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // 슬라이드
    var swiper = new Swiper(".mySwiper", {
        slidesPerView: 1,
        centeredSlides: true,
        autoplay: {
            delay: 2500,
            disableOnInteraction: false,
        },
        loop :true,
    });

    // 현재 월, 일 계산
    $(function() {
        var now = new Date();
        var month = now.getMonth() + 1; // getMonth()는 0부터 시작하므로 +1
        var day = now.getDate();

        // 한 자리 숫자일 경우 앞에 0을 붙여 두 자리로 표현
        if (month < 10) month = "0" + month;
        if (day < 10) day = "0" + day;

        $('#month').text(month);
        $('#day').text(day);
    });


    // 자정기준 남은 시간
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

        $("#hour").text(hour);
        $("#minute").text(min);
        $("#second").text(sec);
    }
    setInterval(remainedTime, 1000);

    // 시계 시,분,초침 작동 start
    const secondHand = document.querySelector('.secondHand');
    const hourHand = document.querySelector('.hourHand'); // 시침 요소도 있어야 함

    function setDate() {
        const now = new Date();
        const seconds = now.getSeconds();
        const minutes = now.getMinutes();
        const hours = now.getHours() % 12; // 12시간제

        // 초침 각도 계산
        // const secondsDegrees = (seconds / 60) * 360 + 90;
        // secondHand.style.transform = 'translate(-50%, -50%) rotate(' + secondsDegrees + 'deg)';

        // 시침 각도 계산
        const hoursDegrees = (seconds / 12) * 360 + (seconds / 60) * 30 + 90;
        hourHand.style.transform = 'translate(-50%, -50%) rotate(' + hoursDegrees + 'deg)';

        console.log(hoursDegrees)
    }

    // 초침은 1초마다 업데이트
    setInterval(function () {
        setDate();
    }, 1000);

    // 처음 로드시도 한 번 실행
    setDate();
    // 시계 시,분,초침 작동 end



    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		if (!selectedRadio2) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		}

		// let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`);
		// if (!selectedRadio3) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
		// }


		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문'
			,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};

		validateForm(procForm, required);
	}
</script>