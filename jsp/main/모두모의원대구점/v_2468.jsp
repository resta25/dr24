<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'GmarketSans';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansLight.woff') format('woff');
    font-weight: 300;
    font-style: normal;
}
@font-face {
    font-family: 'GmarketSans';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff');
    font-weight: 500;
    font-style: normal;
}
@font-face {
    font-family: 'GmarketSans';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansBold.woff') format('woff');
    font-weight: 700;
    font-style: normal;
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
    font-weight: 700;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.otf') format('opentype');
}

* {font-family: 'GmarketSans';}
.page:not(#page-1){display:none;}
#wrap{max-width:600px; overflow: hidden; height:100vh; background:url("//static.resta.co.kr/event/v_${eventSeq}/bg_01.jpg") no-repeat center center / 100% 100%;}
.form, .form .formContents{background-color: transparent;}
.page:not(#page-1) {padding: 5.7% 7.5% 3%;
    background: #fff;
    max-width: 84%;
    width: 100%;
    box-sizing: border-box;
    margin: 0 auto;
    border-radius: 20px;}
.page .img-area {margin-bottom: 5%;}
/* #page-4 {padding: 0 10% !important;} */

.count-group {display: flex; width: max-content; text-align: center; font-size: 150%; color: #fff; margin: 4% auto 3%; /* padding: 2.35% 3.5%; */ padding-left: 3.5%; background-color: #00005f; border-radius: 999px; align-items: center;}
.count-group span {flex-shrink: 0;}
.count-box {
    flex-shrink: 0;
    margin-left: 3%;
    padding: 2.35% 3.5%;
    background-color: #003aff;
    border-radius: 999px;
}

.page .paging{padding:15% 10% 10%; margin: 0 auto; display: flex;    justify-content: space-between;}
.page .paging button{width:100%; box-sizing: border-box; background: none; padding: 0; cursor: pointer;}
.page .paging button img{width:100%;}
.page .paging button a{display:block;}

.q_txt {    padding: 9% 0 0;
    border-top: 1px solid #f2f2f2;
    text-align: center;
    font-size: 245%;
    font-family: 'Pretendard';
    font-weight: 700;
    letter-spacing: -1.4px;
}
.font-blue {font-family: 'Pretendard'; color: #0050ff; text-decoration: underline;}
.ad_txt {    font-size: 15px;
    font-weight: 400;
    color: #a3a3a3;
    font-family: 'Pretenderd';}
.txt {    font-size: 74.5%;
    font-family: 'Pretendard'; margin: 3% 0 2%;}
#page-4 .mark {
    position: relative;
    font-family: 'Pretendard';
}
#page-4 .mark .mark-txt {
    position: relative;
    z-index: 1;
    font-family: 'Pretendard';
}
#page-4 .mark::after {
    content: ''; 
    z-index: 0;

    position: absolute;
    left: 0;
    bottom: 0;
    width: 100%;
    height: 50%;
    background-color: #e5edff;
}
#page-1 {padding: 0 11.8%;}
#page-1 .paging{padding-top:5%;}
#page-4 .q_txt {font-size: 220%;}

.form-box {margin-top: 5%;}
#wrap .formContents {position: static;}
.form .formContents .description{text-align:center;box-sizing:border-box;}
.form-box .form-box-top {padding:5% 5% 0;}
.form-box .description {padding-bottom:2%;}
.form .question_box {text-align: center; padding: 4% 0 0; margin-bottom: 5%;}
.form .question_box .q_select {}
.form .question_box .q_select label{width:100%;padding-bottom:3%;cursor:pointer;}
.form .question_box .q_select label img{ width:95%;}
.form .formContents label img {width: 100%;}

/* 이름, 전화번호 boz */
.formGroup {}
.form .table_box{ padding:0;background:#f4f4f4;border-radius:15px; margin-bottom:7px; }
.form .table_box input {text-align: center; background-color: #f2f2f2; border-radius: 20px; padding: 5.85% 0;}
.form .table_box input::placeholder{font-size: 120%; text-align: center; color: #bcc2c8; font-family: 'Pretendard';}

.form .table_box.top {width:95%;}
.form .table_box.middle {width: 95%;}
.form .table_box.bottom {width:95%;}
.form .table_box.txt_box {width:95%; height: 130px;}
.form .table_box.bottom input {}

/* 개인정보 처리방침 */
.btn-agreement {font-size: 100%; text-align: center; display: block; color: #fff; font-family: 'Pretendard';}

/* submit btn */
.form .submit {width: 85%; margin: 0 auto; padding: 1% 0;}
.form .submit input[type="image"] {width: 100%;}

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

/* font */
@font-face {
    font-family: 'GmarketSansMedium';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff');
    font-weight: normal;
    font-style: normal;
}
@media screen and (max-width: 520px){
    .q_txt {font-size: 200%;}
    #page-4 .q_txt {font-size: 185%;}
    .ad_txt {font-size: 13px;}
}
@media screen and (max-width: 480px){
    .count-group {font-size: 125%;}
    #page-4 .q_txt {
        font-size: 165%;
    }
    .form .description p,
    .form .description .ad_txt,
    .form .description span {font-size: 70%;}
    .form .table_box input {font-size: 110%;}
}
@media screen and (max-width: 430px){
    .q_txt {
        font-size: 180%;
    }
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
        <div class="count-group"><span><strong>선착순 마감</strong>까지</span> <span class="count-box"><strong class="count"></strong> 남았습니다.</span></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

		<div class="formContents"> 
			<div class="clock-work"></div>
            <section class="page" id="page-1">
                <div class="poster_01">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
                    <a href="javascript:void(0);" class="btn-agreement">혜택 제공을 위한 개인정보처리방침에 동의해 주세요</a>
                </div>

                <p class="paging poster_02">
                    <label><input type="checkbox" name="agBox" class="first" onclick="show2pg()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_next.png"></label>
                    <!-- <button type="button" onclick="show2pg()" class="first"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></button>	 -->
                </p>
			</section>

			<section class="page" id="page-2">
                <div class="img-area poster_03"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage1.png"></div>
                <div class="q_txt">
                    Q1. <br />
                    <span class="font-blue">어떤 부위를 희망</span> 하시나요?
                </div>
                <div class="question_box">
					<div class="q_select">
						<label><input type="radio" onclick="setTimeout(show3pg, 50)" name="tadd1" value="이마"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_01_off.png"></label>
						<label><input type="radio" onclick="setTimeout(show3pg, 50)" name="tadd1" value="정수리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_02_off.png"></label>
						<label><input type="radio" onclick="setTimeout(show3pg, 50)" name="tadd1" value="여러부위"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_03_off.png"></label>
						<label><input type="radio" onclick="setTimeout(show3pg, 50)" name="tadd1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_04_off.png"></label>
					</div>
				</div>              
			</section>

			<section class="page" id="page-3">
                <div class="img-area poster_05"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage2.png"></div>
                <div class="q_txt">
                    Q2. <br />
                    <span class="font-blue">연령대</span>가 어떻게 되시나요?
                </div>
                    <div class="question_box">
                        <div class="q_select">
                            <label><input type="radio" onclick="setTimeout(show4pg, 50)" name="tadd2" value="20대"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_off.png"></label>
                            <label><input type="radio" onclick="setTimeout(show4pg, 50)" name="tadd2" value="30대"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_off.png"></label>
                            <label><input type="radio" onclick="setTimeout(show4pg, 50)" name="tadd2" value="40대"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_off.png"></label>
                            <label><input type="radio" onclick="setTimeout(show4pg, 50)" name="tadd2" value="50대 이상"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_off.png"></label>
                        </div>
                    </div>              
			</section>

			<section class="page" id="page-4">
                <div class="img-area poster_07"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage3.png"></div>
                <div class="q_txt">
                    <div class="ad_txt">참여자의 개인정보를 이벤트혜택 제공 외 <br /> 어떠한 목적으로도 사용하지 않습니다.</div>
                    <div class="txt"><span class="mark"><span class="mark-txt">지금 여기서만 최저가 혜택</span></span>을 드립니다.</div>
                    혜택 받으실 분의 <br />
                    <span class="font-blue">이름과 연락처</span>를 입력해 주세요
                </div>
                <div class="poster_08">
                </div>
                    <div class="form-box poster_09">
                        <div class="formGroup">
                            <div class="table_box top">
                                <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름"/>
                            </div>
                            <div class="table_box bottom">
                                <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="연락처"/>
                            </div>
                            <div class="submit"><input type="image" value="" onclick="fnForm('form-1');" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" /></div>
                        </div>
                        <div class="description">
                            <div class="description-info">
                            <p id="event-period"></p>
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
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function(){
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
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
        animation02.from('#page-2 .q_txt', {x: +200, opacity: 0, duration: 0.3});
        animation02.from('#page-2 .poster_04', {x: +200, opacity: 0, duration: 0.3});
        animation02.from('#page-2 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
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
        animation03.to('#page-2 .q_txt', {x: -100, opacity: 0, stagger: 0.1});
        animation03.to('#page-2 .question_box .q_select > label', {x: -100, opacity: 0, stagger: 0.1});
        animation03.to('#page-2', { display: 'none' });
        animation03.to('#page-3', { display: 'block', duration: 0.1 });
        animation03.from('#page-3 .poster_05', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-3 .q_txt', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-3 .poster_06', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-3 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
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
        animation04.to('#page-3 .q_txt', { x: -100, opacity: 0, delay: 0.4, duration: 0.3, stagger: 0.1, ease: "power1.out"}, 0);
        animation04.to('#page-3 .poster_06', { x: -100, opacity: 0, delay: 0.4, duration: 0.3, stagger: 0.1, ease: "power1.out"}, 0);
        animation04.to('#page-3 .question_box .q_select > label', {x: -100, opacity: 0, stagger: 0.1});
        animation04.to('#page-3', { display: 'none', duration: 0.1 });
        animation04.to('#page-4', { display: 'block', duration: 0.1 });
        animation04.from('#page-4 .poster_07', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .q_txt', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .poster_08', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .formGroup', {y: +100, opacity: 0, duration: 0.3});
        animation04.from('#page-4 .description', {y: +100, opacity: 0, duration: 0.3});
    }

    $('input[name*=tadd]').bind('click', function(){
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