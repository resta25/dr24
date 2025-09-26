<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
* {font-family: 'Pretendard-Regular';}
.page:not(#page-1){display:none;}
#wrap{max-width:640px;height:100vh;}
.form {position: absolute; top: 0%; left: 50%; transform: translateX(-50%); width: 100%; background: none;}
.form, .form .formContents{}
.page {width: 90%; margin: 0 auto;}
.page .img-area {margin-bottom: 3%;}

/* 룰렛 영역 */
.roulette {padding: 5%;}
.roulette image {width: 100%;}
.count_box {width: 100%; text-align: center; font-size: 200%; color: #fff; position: absolute; top: 38.5%; left: 54%; transform: translateX(-50%);}
.count {color: #00fff0;}

/* 시침, 초침 */
.container {position: relative;}
.clock{position: absolute; top: 51.5%; left: 13%; background-color: #434f59; transition : all 0.05s; transition-timing-function : cubic-bezier(0.1, 2.7, 0.58, 1); transform-origin : 100%;}
.hourHand{width: 1.5%; height: 2px; transform: translate(-50%, -50%) rotate(0deg);}
.secondHand{left: 12.5%; width: 2.5%; height: 2px; transform: translate(-50%, -50%) rotate(0deg);}

.page .paging{padding:15% 10% 10%; margin: 0 auto; display: flex;    justify-content: space-between;}
.page .paging button{width:100%; box-sizing: border-box; background: none; padding: 0; cursor: pointer;}
.page .paging button img{width:100%;}
.page .paging button a{display:block;}

#page-1 .paging{padding-top:5%;}
#page-1 .img-area:nth-child(1) {margin: 0 -5.5% 3%;}

.form-box {margin-top: 10%;}
#wrap .formContents {position: static;}
.form .formContents .description{width:80%;margin:0 auto;text-align:center;box-sizing:border-box;}
.form-box .form-box-top {padding:5% 5% 0;}
.form-box .description {padding-bottom:2%;}
.form .question_box {text-align: center; padding: 4% 0 0; margin-bottom: 5%;}
.form .question_box .q_select {}
.form .question_box .q_select label{width:80%;padding-bottom:3%;cursor:pointer;}
.form .question_box .q_select label img{width:95%;}

/* 이름, 전화번호 boz */
.formGroup {}
.form .table_box{ padding:0;background:#f4f4f4;border-radius:15px; margin-bottom:7px; }
.form .table_box input {background: #fff; border-radius: 15px; font-size: 120%; padding: 3%; text-align: center; border: 1px solid #75797a; text-align: center; }
.form .table_box input::placeholder{font-size: 120%; text-align: center; color: #323232; text-align: center;}

.form .table_box.top {width:95%;}
.form .table_box.middle {width: 95%;}
.form .table_box.bottom {width:95%;}
.form .table_box.txt_box {width:95%; height: 130px;}
.form .table_box.bottom input {}

/* 개인정보 처리방침 */
.btn-agreement {font-size: 100%; text-align: center; font-weight: 700; display: block; color: #757474; font-weight: normal;}

/* submit btn */
.form .submit {width: 85%; margin: 0 auto; padding: 8% 0;}
.form .submit input[type="image"] {width: 100%;}

.gage {padding: 0 10%;}
.poster_10 {margin-top: 10%;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 65%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

/* font */
@font-face {
    font-family: 'GmarketSansMedium';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff');
    font-weight: normal;
    font-style: normal;
}
@media screen and (max-width: 500px){
    .count_box {font-size: 130%; top: 39.5%;}
    .form .description span,
    .form .description p,
    .form .description .ad_txt {font-size: 80%;}
}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"><!-- 애니메이션 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js" integrity="sha512-7eHRwcbYkK4d9g/6tD/mhkf++eoTHwpNM9woBxtPUBWm67zeAfFC+HrdoE2GanKeocly/VxeLvIqwvCdk7qScg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<!-- include -->
<div class="overlay"></div>
<div class="agreeModalBox">
	<div class="closeBtn">X</div>          
	<div class="newAgreement">
        <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;"  target="_blank">개인정보 처리방침</a></div>
		<h3>개인정보 수집 및 이용 동의</h3>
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
</div>
<div id="wrap"> 
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/bg_01.jpg"></div>
    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">

        <div class="container">
            <div class="img-area roulette"><img src="//static.resta.co.kr/event/v_${eventSeq}/popup_01.png"></div>
            <div class="count_box">혜택 마감까지 <span class="count"></span> 남았습니다.</div>
            <!-- 시침 -->
            <!-- <div class="clock hourHand" style="transform: translate(-50%, -50%) rotate(106.5deg);"></div> -->
            <!-- 초침 -->
            <!-- <div class="clock secondHand" style="transform: translate(-50%, -50%) rotate(162deg);"></div> -->
        </div>

		<div class="formContents"> 
			<div class="clock-work"></div>
            <section class="page" id="page-1">
                <div class="poster_01">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
                    <a href="javascript:void(0);" class="btn-agreement poster_03">혜택 제공을 위한 개인정보처리방침에 동의해 주세요</a>
                    <input type="hidden" name="agBox" value="Y" checked>
                </div>

                <p class="paging poster_02">
                    <button type="button" class="first" onclick="show2pg()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></button>	
                </p>
			</section>

			<section class="page" id="page-2">
                <div class="img-area poster_03 gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_01.png"></div>
                <div class="img-area poster_04"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                <div class="question_box">
					<div class="q_select">
						<label><input type="radio" onclick="setTimeout(show3pg, 100)" name="tadd1" value="이마"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
						<label><input type="radio" onclick="setTimeout(show3pg, 100)" name="tadd1" value="정수리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
						<label><input type="radio" onclick="setTimeout(show3pg, 100)" name="tadd1" value="여러 부위"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
						<label><input type="radio" onclick="setTimeout(show3pg, 100)" name="tadd1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_04.png"></label>
					</div>
				</div>              
			</section>

			<section class="page" id="page-3">
            <div class="img-area poster_05 gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_02.png"></div>
            <div class="img-area poster_06"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
                <div class="question_box">
					<div class="q_select">
						<label><input type="radio" onclick="setTimeout(show4pg, 100)" name="tage" value="20"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
						<label><input type="radio" onclick="setTimeout(show4pg, 100)" name="tage" value="30"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
						<label><input type="radio" onclick="setTimeout(show4pg, 100)" name="tage" value="40"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_07.png"></label>
						<label><input type="radio" onclick="setTimeout(show4pg, 100)" name="tage" value="50"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_08.png"></label>
					</div>
				</div>              
			</section>

			<section class="page" id="page-4">
                <div class="img-area poster_9 gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_03.png"></div>
                <div class="img-area poster_10"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
                <div class="form-box poster_12">
                    <div class="formGroup">
                        <div class="table_box top">
                            <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름"/>
                        </div>
                        <div class="table_box bottom">
                            <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="전화번호"/>
                        </div>
                        <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png" /></div>
                    </div>
                    <div class="description">
                        <div class="description-info">
                            <p id="event-period">이벤트 기간 :<?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                            <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                        </div>
                        <span>대상 :  ${resVo.target}</span>
                    </div>
                </div>
			</section>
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
<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>	
<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>	
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
	})

    // 개인정보 처리방침 모달창
    $('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
        $('.overlay').fadeIn();
    });

    // 개인정보처리방침 닫기 버튼 클릭 시 클로징
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
        $('.overlay').fadeOut();
    });


    let isAnimating = false;

    // 첫번째 페이지
    function show1pg(){    
        const animation01 = gsap.timeline();
        animation01.from('#page-1 .poster_01', { y: +50, delay: 0.2, opacity: 0, ease: "power1.out"},0);
        animation01.from('#page-1 .poster_02', { y: +50, delay: 0.4, opacity: 0,},0);
    }
    show1pg();
    // add 설문 페이지
    function show2pg() {
        const animation02 = gsap.timeline();
        animation02.to('#page-1 .poster_01', { x: -100, opacity: 0, delay: 0.1, duration: 0.2 }, 0);
        animation02.to('#page-1 .poster_02', { x: -100, opacity: 0, delay: 0.2, duration: 0.2,}, 0);
        animation02.to('#page-1', { display: 'none' });
        animation02.to('#page-2', { display: 'block'});
        animation02.from('#page-2 .poster_03', {x: +200, opacity: 0, duration: 0.1});
        animation02.from('#page-2 .poster_04', {x: +200, opacity: 0, duration: 0.1});
        animation02.from('#page-2 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3,});
    }
    function show3pg() {
        const animation03 = gsap.timeline();
        animation03.to('#page-2 .poster_03', { x: -100, opacity: 0, delay: 0.1, duration: 0.2}, 0);
        animation03.to('#page-2 .poster_04', { x: -100, opacity: 0, delay: 0.2, duration: 0.2, stagger: 0.1}, 0);
        animation03.to('#page-2 .question_box .q_select > label', {x: -100, opacity: 0,});
        animation03.to('#page-2', { display: 'none' });
        animation03.to('#page-3', { display: 'block', /* duration: 0.1 */ });
        animation03.from('#page-3 .poster_05', {x: +200, opacity: 0, duration: 0.1});
        animation03.from('#page-3 .poster_06', {x: +200, opacity: 0, duration: 0.1});
        animation03.from('#page-3 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3,});
    }
    function show4pg() {
        if (isAnimating) return; // 중복 실행 방지
		isAnimating = true;
        const animation04 = gsap.timeline();
        animation04.to('#page-3 .poster_05', { x: -100, opacity: 0, delay: 0.1, duration: 0.2}, 0);
        animation04.to('#page-3 .poster_06', { x: -100, opacity: 0, delay: 0.2, duration: 0.2,}, 0);
        animation04.to('#page-3 .question_box .q_select > label', {x: -100, opacity: 0,});
        animation04.to('#page-3', { display: 'none',/*  duration: 0.1 */ });
        animation04.to('#page-4', { display: 'block',/*  duration: 0.1 */ });
        animation04.from('#page-4 .poster_9', {y: +100, opacity: 0, duration: 0.1});
        animation04.from('#page-4 .poster_10', {y: +100, opacity: 0, duration: 0.2});
        animation04.from('#page-4 .table_box.top', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .table_box.bottom', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .submit', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .description', {y: +100, opacity: 0, duration: 0.3});
    }

    // 신청 인원 카운트다운 기능
    let remainingCount = 45; // 초기 인원수
    const $countElement = $('.remaining-count'); // 숫자를 표시하는 요소

    // 카운트다운 시작
    const countdownInterval = setInterval(() => {
        if (remainingCount > 1) {
            remainingCount--; // 1명 차감
            $countElement.text(remainingCount + '명'); // 새로운 값 표시
        } else {
            clearInterval(countdownInterval); // 0명이 되면 카운트다운 중지
            $countElement.text(1 + '명'); // 0으로 표시
        }
    }, 5000); // 5000ms = 5초 간격

    $('input[name=tadd1], input[name=tage]').bind('click', function(){
		$('label', $(this).parents('.q_select')).each(function(i,t) {
			$('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
		});
		$('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
	});


    // count
    $(document).ready(function() {
        let count = 45; // 초기 인원 수
        const intervalTime = 3000; // 3초마다 업데이트

        // 인원 수 업데이트 함수
        function updateCount() {
            let countText = count + '명'
            $('.count').text(countText); // 인원 수를 화면에 표시

            count--; // 인원 수 감소
            if (count < 0) {
                count = 45; // 0이 되면 다시 45로 초기화
            }
        }

        // 3초마다 updateCount 함수 실행
        setInterval(updateCount, intervalTime);

        // 페이지 로드 시 초기 인원 표시
        updateCount();
    });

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

		let selectedRadio2 = procForm.querySelector(`input[name="tage"]:checked`);
		if (!selectedRadio1) {
			alert("연령을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='age']").value = selectedRadio2.value;
		}
		
		// let selectedRadio2 = procForm.querySelector('input[name="tadd2"]:checked');
		// if (!selectedRadio2) {
		// 	alert("연령 항목을 선택해주세요.");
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
			,'add1': '설문'
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForms(procForm, required);
	}
</script>