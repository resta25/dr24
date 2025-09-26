<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
* {font-family: 'Gmarket Sans';}
.page:not(#page-1){display:none;}
#wrap{background:#e8f6ff; padding-top: 3%; font-family: "Pretendard-Regular", sans-serif;}
.form {padding-bottom: 15%;}
.form, .form .formContents{background-color:#e8f6ff;}
.page:not(#page-1) {padding: 5% 10% 3%;}
.page {text-align: center;}
.page .img-area {margin-bottom: 5%;}
.page .img-area:not(.step) {font-size: 330%; font-weight: 700; font-family: "Pretendard-Regular", sans-serif; letter-spacing: -0.04em;}
#page-4.page .img-area:not(.step) {font-size: 200%; font-weight: 600;}
#page-4.page .img-area:not(.step) span {border-bottom: 2px solid #000; letter-spacing: -0.06em; box-sizing: border-box;}

.step {background-color: #d4eaf9; margin: 0 auto; font-size: 200%; font-weight: 600; width: 115px; height: 60px; border-radius: 999px; display: flex; align-items: center; justify-content: center; line-height: 1; font-family: "Pretendard-Regular", sans-serif;}
.font-blue {color: #0000ed;}

/* 룰렛 영역 */
.roulette {padding: 3% 5%;}
.roulette image {width: 100%;}
/* .remaining-box {width: max-content; text-align: center; font-size: 150%; color: #fff; position: absolute; top: 50%; left: 25%; transform: translateY(-50%);} */
/* 신청자 수 CSS */
.remaining-box {display: flex; align-items: center; justify-content: center; gap: 1em; width: 90%; margin: 0 auto; padding: 2em 0; text-align: center; border-radius: 1.2em; color: #fff; background-color: #00004a;
box-shadow: 0 15px 15px rgba(0, 0, 41, 0.1); font-size: 70%;}
.remaining-box .remaining-box-inner {font-size: 2.9em; font-weight: 500; line-height: 1; display: flex ; align-items: center; background: url(//static.resta.co.kr/event/v_1350/icon_01.png) no-repeat center; background-size: 25px 25px; background-position: left; padding-left: 1em;}
#eventCnt {color: #00f6ff;}

.page .paging {display: flex; justify-content: center; align-items: center; max-width: 437px; margin: 3% auto 0; border-radius: 16px; overflow: hidden;}
.page .paging label {padding: 3% 0; width: 100%; background-color: #000; font-size: 300%; color: #fff; text-align: center; font-weight: 600;}
.page .next_btn {display: flex; justify-content: center; align-items: center; max-width: 437px; margin: 3% auto 0; border-radius: 16px; padding: 3% 0; width: 100%; background-color: #000; font-size: 300%; color: #fff; text-align: center; font-weight: 600;}
.page .paging button{width:100%; box-sizing: border-box; background: none; padding: 0; cursor: pointer;}
.page .paging button img{width:100%;}
.page .paging button a{display:block;}
/* 
#page-1 .paging{padding-top:5%;} */

.form-box {margin-top: 5%;}
#wrap .formContents {position: static;}
.form .formContents .description{text-align:center;box-sizing:border-box;}
.form-box .form-box-top {padding:5% 5% 0;}
.form-box .description {padding-bottom:2%;}
.form .question_box {text-align: center; padding: 4% 0 0; margin-bottom: 5%;}
.form .question_box .q_select {}
.form .question_box .q_select label{width: 100%; padding: 2.5% 0; cursor: pointer; font-weight: 700; font-size: 260%; background: #fff; border-radius: 12px; border: 2px solid #ddd;}
.form .question_box .q_select label + label {margin-top: 3%;}
.form .question_box .q_select label img{width:95%;}

/* 이름, 전화번호 boz */
.formGroup {}
.form .table_box{ display: flex; align-items: center; font-weight: 700; font-size: 260%; background: #fff; border-radius: 12px; border: 2px solid #ddd; padding: 3% 5%; text-align: left; box-sizing: border-box;}
.form .table_box .label {flex-shrink: 0; width: 150px; color: #0000ed;}
.form .table_box .label span {color: #000;}
.form .inp {font-size: 90%;}
/* .form .table_box input {background: #fff; border-radius: 15px; font-size: 90%; padding: 3%; text-align: center; border: 1px solid #75797a; text-align: left;} */
.form .table_box input::placeholder{font-size: 100%; text-align: center; color: #cccccc; text-align: left;}

.form .table_box.top {width:95%;}
.form .table_box.middle {width: 95%;}
.form .table_box.bottom {width:95%; margin-top: 2%;}
.form .table_box.txt_box {width:95%; height: 130px;}
.form .table_box.bottom input {}

/* 개인정보 처리방침 */
.btn-agreement {position: absolute;background-color: transparent; width: 22%;height: 24px;bottom: 5%;left: 51.5%; transform: translateX(-50%);}

/* submit btn */
.form input[type="submit"] {width: 85%; margin: 0 auto; padding: 1% 0; border: none;}
/* .form .submit input[type="image"] {width: 100%;} */

.form .description p {font-size: 90%;}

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

.form .question_box .q_select label{background-color: #fff;}
.form .question_box .q_select label.on {border-color: #0000ed; color:#0000ed;}
.form input[type="submit"] {background-color: #0000ed; display: flex; justify-content: center; border: none; align-items: center; max-width: 437px; margin: 5% auto 3%; border-radius: 16px; padding: 3% 0; width: 100%; font-size: 300%; color: #fff; text-align: center; font-weight: 600;}

/* font */
@font-face {
    font-family: 'GmarketSansMedium';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff');
    font-weight: normal;
    font-style: normal;
}
@media screen and (max-width: 480px){
    .remaining-box {left: 23%;}
    .form .description p,
    .form .description .ad_txt,
    .form .description span {font-size: 80%;}
    .form .table_box input {font-size: 90%;}
    .remaining-box {font-size: 55%;}
    .remaining-box .remaining-box-inner {background-size: 20px 20px; padding-left: 1.25em; font-size: 2.4em; line-height: 1.25;}
    .page .paging {max-width: 340px;}
    .page .paging label {font-size: 230%;}
    .page .next_btn, .form input[type="submit"] {max-width: 340px; font-size: 230%;}
    .step {font-size: 150%; width: 95px; height: 40px;}
    .page .img-area:not(.step) {font-size: 200%;}
    .form .question_box .q_select label {font-size: 200%;}
    .form-box {margin-top: 9%;}
    .page:not(#page-1) {padding: 5% 7% 3%;}
    #page-4.page .img-area:not(.step) {font-size: 160%;}
    .form .table_box {font-size: 180%;}
    .form .table_box .label {width: 95px;}
}

@media screen and (max-width: 390px){
    .remaining-box .remaining-box-inner {background-size: 15px 15px;}
    .page .paging {max-width: 310px;}
    .page .paging label {font-size: 210%;}
    .page .next_btn, .form input[type="submit"] {max-width: 310px; font-size: 210%;}
    .step {width: 75px; height: 30px;}
    .page .img-area:not(.step) {font-size: 190%;}
    .form .question_box .q_select label {font-size: 200%;}

    #page-4.page .img-area:not(.step) {font-size: 150%;}
    .form .table_box {font-size: 170%;}
    .form .table_box .label {width: 90px;}
}

</style>
<!-- include -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"><!-- 애니메이션 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js" integrity="sha512-7eHRwcbYkK4d9g/6tD/mhkf++eoTHwpNM9woBxtPUBWm67zeAfFC+HrdoE2GanKeocly/VxeLvIqwvCdk7qScg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

<div class="overlay"></div>
<div class="agreeModalBox">
	<div class="closeBtn">X</div>          
	<div class="newAgreement">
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
</div>
<div id="wrap"> 
	<div class="container">
        <div class="remaining-box">
            <div class="remaining-box-inner">
                현재까지&nbsp; <span id="eventCnt">00</span>명이 신청했습니다.
            </div>
        </div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

		<div class="formContents"> 
			<div class="clock-work"></div>
            <section class="page" id="page-1">
                <div class="poster_01">
                    <div class="img-area">
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg">
                        <a href="javascript:void(0);" class="btn-agreement"></a>
                    </div>
                </div>

                <p class="paging poster_02">
                    <label><input type="checkbox" name="agBox" class="first" onclick="show2pg()">동의</label>
                    <!-- <button type="button" onclick="show2pg()" class="first"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></button>	 -->
                </p>
			</section>

			<section class="page" id="page-2">
                <div class="img-area poster_03 step">1</div>
                <div class="img-area poster_04"><span class="font-blue">고민 부위</span>가 어떻게 되시나요?</div>
                <div class="question_box">
					<div class="q_select">
						<label><input type="radio" onclick="show3pg()" name="tadd1" value="이마">이마</label>
						<label><input type="radio" onclick="show3pg()" name="tadd1" value="헤어라인">헤어라인</label>
						<label><input type="radio" onclick="show3pg()" name="tadd1" value="정수리">정수리</label>
						<label><input type="radio" onclick="show3pg()" name="tadd1" value="가르마">가르마</label>
						<label><input type="radio" onclick="show3pg()" name="tadd1" value="기타">기타</label>
					</div>
				</div>
                <div class="next_btn" onclick="pageFucAdd1()">계속하기</div>     
			</section>

			<section class="page" id="page-3">
                <div class="img-area poster_05 step">2</div>
                <div class="img-area poster_06"><span class="font-blue">나이</span>가 어떻게 되시나요?</div>
                    <div class="question_box">
                        <div class="q_select">
                            <label><input type="radio" onclick="show4pg()" name="tadd2" value="20대">20대</label>
                            <label><input type="radio" onclick="show4pg()" name="tadd2" value="30대">30대</label>
                            <label><input type="radio" onclick="show4pg()" name="tadd2" value="40대">40대</label>
                            <label><input type="radio" onclick="show4pg()" name="tadd2" value="50대">50대</label>
                            <label><input type="radio" onclick="show4pg()" name="tadd2" value="60대">60대</label>
                        </div>
                    </div>
                    <div class="next_btn" onclick="pageFucAdd2()">계속하기</div>
			</section>

			<section class="page" id="page-4">
                <div class="img-area poster_07 step">3</div>
                <div class="poster_08">
                    <div class="img-area">참여자의 개인정보를 이벤트 혜택 제공 외<br />
                    <span>어떠한 목적으로도 사용하지 않습니다.</span>
                </div>
                </div>
                    <div class="form-box poster_09">
                        <div class="formGroup">
                            <div class="table_box top">
                                <div class="label"><span>이름</span>*</div>
                                <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름"/>
                            </div>
                            <div class="table_box bottom">
                                <div class="label"><span>연락처</span>*</div>
                                <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="- 없이 입력"/>
                            </div>
                            <div class="submit"><input type="submit" value="혜택 신청하기" onclick="fnForm('form-1');" /></div>
                        </div>
                        <div class="description">
                            <div class="description-info">
                            <p id="event-period"></p>
                            <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                            <span class="target">대상 : ${resVo.target}</span>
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
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function(){
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
        eventCount(`${eventSeq}`);
    });

    function pageFucAdd1() {
		if (isAnimating) return; // 애니메이션 중이면 무시
        if($('input[name="tadd1"]').is(':checked')) {
			show3pg()
        } else {
            alert('설문을 체크해 주세요.');
        }
    }

    	function pageFucAdd2() {
		if (isAnimating) return; // 애니메이션 중이면 무시
        if($('input[name="tadd2"]').is(':checked')) {
            show4pg()
        } else {
            alert('설문을 체크해 주세요.');
        }
	}

    $('input[name*="tadd"]').bind('click', function() {
		$(this).closest('.q_select').find('label').removeClass('on');			
		$(this.parentNode).addClass('on');	
	});
    

    let isAnimating = false; // 애니메이션 상태 플래그
    // 첫번째 페이지
    function show1pg(){    
        const animation01 = gsap.timeline();
        animation01.from('#page-1 .poster_01', { y: +50, delay: 0.2, opacity: 0, ease: "power1.out"},0);
        animation01.from('#page-1 .poster_02', { y: +50, delay: 0.8, opacity: 0, stagger: 0.1, ease: "power1.out"},0);
    }
    show1pg();
    // 두번째 페이지
    function show2pg() {
        if (isAnimating) return; // 이미 애니메이션 중이면 실행 안 함
        isAnimating = true; // 애니메이션 시작 상태로 변경

        const animation02 = gsap.timeline({
            onComplete: () => {
                isAnimating = false; // 애니메이션 끝나면 플래그 해제
            }
        });
        animation02.to('#page-1 .poster_01', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation02.to('#page-1 .poster_02', { x: -100, opacity: 0, delay: 0.6, duration: 0.3, ease: "power1.out"}, 0);
        animation02.to('#page-1', { display: 'none' });
        animation02.to('#page-2', { display: 'block', duration: 0.1 });
        animation02.from('#page-2 .poster_03', {x: +200, opacity: 0, duration: 0.3});
        animation02.from('#page-2 .poster_04', {x: +200, opacity: 0, duration: 0.3});
        animation02.from('#page-2 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
        animation02.from('#page-2 .next_btn', {x: +200, opacity: 0, duration: 0.3});
    }
    // 세번째 페이지
    function show3pg() {
        if (isAnimating) return; // 이미 애니메이션 중이면 실행 안 함
        isAnimating = true; // 애니메이션 시작 상태로 변경

        const animation03 = gsap.timeline({
            onComplete: () => {
                isAnimating = false; // 애니메이션 끝나면 플래그 해제
            }
        });
        animation03.to('#page-2 .poster_03', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation03.to('#page-2 .poster_04', { x: -100, opacity: 0, delay: 0.4, duration: 0.3, ease: "power1.out"}, 0);
        animation03.to('#page-2 .question_box .q_select > label', {x: -100, opacity: 0, duration: 0.3, stagger: 0.1});
        animation03.to('#page-2 .next_btn', {x: -100, opacity: 0, stagger: 0.1});
        animation03.to('#page-2', { display: 'none' });
        animation03.to('#page-3', { display: 'block', duration: 0.1 });
        animation03.from('#page-3 .poster_05', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-3 .poster_06', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-3 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
        animation03.from('#page-3 .next_btn', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
    }

    // 마지막 페이지
    function show4pg() {
        if (isAnimating) return; // 이미 애니메이션 중이면 실행 안 함
        isAnimating = true; // 애니메이션 시작 상태로 변경

        const animation04 = gsap.timeline({
            onComplete: () => {
                isAnimating = false; // 애니메이션 끝나면 플래그 해제
            }
        });
        animation04.to('#page-3 .poster_05', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation04.to('#page-3 .poster_06', { x: -100, opacity: 0, delay: 0.4, duration: 0.3, stagger: 0.1, ease: "power1.out"}, 0);
        animation04.to('#page-3 .question_box .q_select > label', {x: -100, opacity: 0, duration: 0.3, stagger: 0.1});
        animation04.to('#page-3 .next_btn', {x: -100, opacity: 0, stagger: 0.1});
        animation04.to('#page-3', { display: 'none', duration: 0.1 });
        animation04.to('#page-4', { display: 'block', duration: 0.1 });
        animation04.from('#page-4 .poster_07', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .poster_08', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .formGroup', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .description', {y: +100, opacity: 0, duration: 0.3});
    }

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
    });

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		if (!selectedRadio2) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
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