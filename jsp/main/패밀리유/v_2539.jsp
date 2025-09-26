<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {padding-bottom: 10%; font-family: 'Pretendard'; background: #f4f4f4;} 
.form .submit input[type="image"] {width: 100%;}

/* 고정버튼 */
.fixed {position: fixed; z-index: 9; bottom: 0%; cursor: pointer;}

.timer-box {display: block; background-color: #000; color: #fff; padding: 3.25% 0; font-size: 225%; text-align: center; font-weight: 600; line-height: 1;}
#timer {color: #ffd0ea;}
#event-period {font-size: 100%; margin: 0; padding: 1em; background-color: #f1f1f1; text-align: center; color: #999;}

/* 카운팅 */
.count-box {position: absolute; top: 49%; transform: translateY(-50%); right: 40%; color: #ffef7d; font-size: 2.3rem; font-weight: 700;}
.count-bottom-box {display: block; text-align: center; font-size: 2.7rem; padding: 1rem 0; font-weight: 700; display: flex; align-items: center; justify-content: center;}
.count-bottom-box img {width: 3.5%; }
.count-bottom-box img:nth-of-type(1) {margin-right: 0.5rem;}
.count-bottom-box img:nth-of-type(2) {transform: rotate(180deg); margin-left: 0.5rem;}
.count-bottom-box #count2 {color: #085fff; }
.pointColor {color: #085fff;}


/* 슬라이드영역 */
.swiper-box {position: absolute; top: 25%; left: 50%; transform: translateX(-50%); width: 95%;}

/* 이름, 나이, 연락처 입력칸 */
.form_inner {background: #f2e1ea; padding: 3% 8%;}
.formGroup .user_info {display: flex; flex-flow: column;}
.legend {padding: 1.4rem 0 1rem;  font-weight: 700; font-size: 1.5rem; display: inline-block;}
.legend::after {display: inline-block; content: '*'; color: #f03091; position: relative; top: -2px; left: 2px;}
.formGroup .user_info input {padding: 1.4rem; padding-right: 0; font-size: 1.4rem; background: #fff; border: 2px solid #000; border-radius: 0.5rem;}

/* 지역선택 설문 */
.grid2 {display: flex; gap: 1rem;}
.nice-select {height: 4.2rem; line-height: 4.2rem; border: 2px solid #000; font-size: 1.2rem;}
.nice-select.wide .list {max-height: 20rem; overflow-y: auto;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto; font-size: 0.7rem;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {width: 100%; margin: 1rem auto;}
.form .description p,
.form .description span,
.form .description .ad_txt {font-weight: normal; font-size: 1rem; padding: 0;}


/* 실시간 신청 현황 */
.subscribe_container {background: #f1f1f1;}
.subscribe-title {text-align: center; font-size: 2.6rem; color: #085fff; font-weight: 700;}
/* .subscribe_container .img-area   */
.subscribe {height: 390px; overflow: hidden; margin: 2% 5% 10%; margin-top: 0; background: #fff; border-radius: 0.8em; padding: 2.5% 1%;}
.subscribe_bg {background-color:#1c1c34 ;}
.subscribe .content {padding: 0; padding-bottom: 0.5rem; display: flex; align-items: center; font-size: 150%; font-weight: 500; margin: 1% 0; justify-content: space-between; border-bottom: 1px dashed #eee;}
.subscribe .content > div {width: calc(100% / 4); text-align: center; padding: 0.2rem;}
.subscribe .content .name {width: 15%;}
.subscribe .content .text {width: 17%;}
.color-bg {
        background-color: #fff3fa;
        color: #f03091;
        font-weight: 700;
        border-radius: 2rem;
    }

@media screen and (max-width: 640px) {
    #event-period {font-size: 80%; padding: 0.7em;}
    .timer-box {font-size: 150%;}
    .subscribe .content {font-size: 100%;}
    .subscribe {height: 250px;}
    .legend {padding: 1.1rem 0 0.7rem; font-size: 1.2rem;}
    .formGroup .user_info input {font-size: 1.1rem;}
}

@media screen and (max-width: 500px){
    /* #wrap {padding-bottom: 0;} */
    .nice-select.wide .list {max-height: 11rem; overflow-y: auto;}
}
@media screen and (max-width: 430px){
    #event-period {font-size: 70%; padding: 0.5em;}
    #wrap {padding-bottom: 15%;}
    /* #timer {font-size: 1rem;} */
    .form_inner {padding: 5%;}

    .subscribe-title {font-size: 1.6rem;}
    .subscribe_container {padding: 0;}
    .subscribe {height: 200px;}

    .legend {padding: 1rem 0 0.5rem; font-size: 1.2rem;}
    .formGroup .user_info input {padding: 1.1rem; padding-right: 0;}
    .formGroup .user_info input, 

    .nice-select {height: 3.2rem; line-height: 3.2rem;}

    .form .description p, 
    .form .description span, 
    .form .description .ad_txt {font-size: 0.8rem;}
    .subscribe .content .text {width: 20%;}
    .subscribe .content .name {width: 10%;}
    .subscribe .content .phone {width: 30%;}

    .count-box {font-size: 1.1rem; top: 51%;}
    .count-bottom-box {font-size: 1.7rem;}
}
@media screen and (max-width: 395px){
    .subscribe .content > div {font-size: 0.7rem;}
    /* .subscribe .content .text {width: 30%;} */
}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard.css" type="text/css"/>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<script src="/js/sojaeji.js"></script>
<!-- include end-->
<div id="wrap"> 
    <div class="img-container">
        <div class="timer-box">
            <span class="today"></span> <span class="font-yellow">무료 체험단 종료까지 <span id="timer"></span></span>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.png"></div> -->
    </div>
    
    <div class="subscribe_container">
        <div class="subscribe-title">
            <div class="img-area">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg">
            </div>
        </div>
        <div class="subscribe" data-limit="10"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="form_inner">
			<div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름 입력" >
                </div>
                <div class="user_info user_age">
                    <span class="legend">나이</span>
                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이 입력">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="'-'없이 입력">
                </div>
			</div>
            
                <input type="radio" class="package" name="tadd1" value="-" checked>

                <div class="form_row">
                    <span class="legend">지역 선택</span>
                    <div class="grid2">
                        <select name="sido2" id="sido2" required=""></select>
                        <select name="gugun2" id="gugun2" required=""></select>
                        <!-- <span class="line"></span> -->
                        <input type="hidden" name="tadd2" id="dong2" value="00000">
                    </div>
                </div>

            <div class="agBox">
                <label><input name="agBox" type="checkbox" checked><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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
                <div class="ad_txt">안심하세요!  ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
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
        <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
    <div class="img-area fixed db_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/next_btn.png"></div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`); // 댓글 관련 함수

        // 타이머
        // 오늘 자정 구하기
        var display = document.querySelector('#timer');
       var now = new Date();
        var tomorrowMidnight = new Date(now.getFullYear(), now.getMonth(), now.getDate() + 1); // 내일 00:00:00
        var duration = tomorrowMidnight - now; // 지금부터 내일 자정까지 남은 시간

        startTimer(duration, display);
	});

    let today = new Date()
    let Year = today.getFullYear()

    function returnComment(resultData, meoreData){
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in resultData) {
				var statusText = Math.random() < 0.5 ? '신청 완료' : '신청 완료'; // 랜덤으로 '접수중' 또는 '접수완료' 선택
				var backgroundClass = statusText === '신청 완료' ? 'color-bg' : ''; // '접수완료'일 경우에만 클래스 추가
				var html  = '<div class="content" data-id="'+ data[v].seq +'">';
					html += '	<div class="name">'+ data[v].name +'</div>';
                    html += '	<div class="phone">'+ data[v].phone + '</div>';
					html += '   <div class="text ' + backgroundClass + '">' + statusText + '</div>'; // 랜덤 텍스트 및 클래스 적용
					html += '	<div class="date">'+ data[v].regDate +'</div>';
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

        
    $(function() {
        //주소 
        new sojaeji('sido2', 'gugun2', 'dong2');
    });

    // 타이머 함수 (카운트 업: 자정부터 지난 시간 표시)
    function startTimer(duration, display) {
        var end = Date.now() + duration;

        var timerInterval = setInterval(function () {
        var remaining = end - Date.now();

        if (remaining <= 0) {
            clearInterval(timerInterval);
            display.textContent = "00:00:00";
            return;
        }

        var hours = Math.floor((remaining % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
        var minutes = Math.floor((remaining % (1000 * 60 * 60)) / (1000 * 60));
        var seconds = Math.floor((remaining % (1000 * 60)) / 1000);

        hours = hours < 10 ? "0" + hours : hours;
        minutes = minutes < 10 ? "0" + minutes : minutes;
        seconds = seconds < 10 ? "0" + seconds : seconds;

            display.textContent = hours + " : " + minutes + " : " + seconds;
        }, 1000);
    }

    // 선착순 카운팅
    $(function () {
        var n = 30;
        var $count = $('#count');
        var $count2 = $('#count2');
        $count.text(n);
        $count2.text(n);

        var timer = setInterval(function () {
            if (n <= 1) {            // 1에서 멈춤
            $count.text(1);
            $count2.text(1);
            clearInterval(timer);
            return;
            }
            n -= 1;
            $count.text(n);
            $count2.text(n);
        }, 2000);
    });

    // 슬라이드
    var swiper = new Swiper(".mySwiper", {
        spaceBetween: 30,
        centeredSlides: true,
        autoplay: {
            delay: 2500,
            disableOnInteraction: false,
        }
    });


    // db-btn 클릭시 db단 이동
    $('.db_btn').on('click',function(){
        const formOffset = $('.form_inner').offset().top;

        $('html, body').animate({
            scrollTop: formOffset
        }, 500); // 500ms 동안 스크롤 이동
    })

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		const selectedRadio1 = procForm.querySelector(`input[name="name"]`).value;
        if (!selectedRadio1) {
            if (event) event.preventDefault();
            alert("이름을 입력해 주세요.");
            $('input[name="name"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='name']").value = selectedRadio1;
        }

        const selectedRadio2 = procForm.querySelector(`input[name="age"]`).value;
        if (!selectedRadio2) {
            if (event) event.preventDefault();
            alert("나이를 입력해 주세요.");
            $('input[name="age"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='age']").value = selectedRadio2;
        }

        const selectedRadio3 = procForm.querySelector(`input[name="phone"]`).value;
        if (!selectedRadio3) {
            if (event) event.preventDefault();
            alert("연락처를 입력해 주세요.");
            $('input[name="phone"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='phone']").value = selectedRadio3;
        }

        let selectedRadio4 = procForm.querySelector('input[name="tadd1"]:checked');
		if (!selectedRadio4) {
		    alert("패키지를 선택해주세요.");
		    return;
		} else {
		    procForm.querySelector("input[name='add1']").value = selectedRadio4.value;
		}

        if($('input[name="tadd2"]').val()=="00000"){
            alert("지역을 선택해주세요!");
            return false;
        }else {
            procForm.querySelector("input[name='add2']").value = $('input[name="tadd2"]').val();
        }
		
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			// , 'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>