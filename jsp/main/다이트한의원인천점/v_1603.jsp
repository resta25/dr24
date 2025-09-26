<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
#wrap{background-color: #ffffff; font-family: "Noto Sans KR", sans-serif;}
#wrap .formContents{position: static;}
.page:not(#page-1){display:none;}
:root{--pointColor: #00b85f}
.mt3 {margin-top:3% !important;}
.mt8 {margin-top:8% !important;}
.mt10 {margin:1% !important;}
.fz-small {font-size:77% !important;}


/* 공통 */
.form {overflow: hidden; display: flex; flex-direction: column;}
#form-1 {background-color: #5a16b9; flex-grow: 1;}
button{background-color: transparent; padding: 0; cursor: pointer;}
input{font-family: "Noto Sans KR", sans-serif;}
.img-area img {margin:0;}
.width60 {width: 60%; margin: 0 auto;}
.width90 {width: 70%; margin: 0 auto;}

/* 남은 인원 카운트 */
.container-top {display: flex; align-items: center; justify-content: center; gap: 2%; background: #797a7e; color: #fff; padding:3%; border-radius: 12rem; margin: 2% auto; width: 65%;}
.container-top .icon {width: 8%;}
.container-top img {width: 100%;}
.remaining-text{color: #fff; font-size: 150%; }
#remaining-num{font-weight: 700; color: #feff00;}

/* 슬라이드 영역 */
.swiper-horizontal {text-align: center;}
.swiper-slide img {width: 100%;}

/* 공통-프로필 관련 */
.profile_box{width: 25%; margin: 0 auto; padding: 3vh 0 0;}
/* 공통-텍스트 관련 */
.page .gage_box {position: relative; padding:5%;}
/* .page .img-area.q_box {padding:5% 0;} */
.page .gage_box img{width: 100%;}
.page .page-title img{width: 100%;}

/* 공통-add 설문 관련 */
.question_box .q_select{display: flex; flex-direction: column; justify-content: center; align-items: center; padding: 0 10% 7vh; gap: 10px;}
.question_box .q_select label{cursor: pointer;}
.question_box .q_select label img{width: 100%;}

/* 1페이지 */
#page-1 {padding-bottom: 25%;}
#page-1 .chat img {width: 100%;}
#page-1 .txt_box {padding: 5% 10%;}
#page-1 .img-area.poster {margin: 5% 0;}

/* 2페이지 */
#page-2 {padding-bottom: 25%;}
#page-2 .img-area {text-align: center; margin-bottom: 5%;}
#page-2 .img-area img {width: 70%;}
#page-2 .question_box {padding-top: 10%;}

/* 3페이지 */
#page-3 {padding-bottom: 25%;}
#page-3 .img-area {text-align: center; margin-bottom: 5%;}
#page-3 .img-area img {width: 70%;}
#page-3 .question_box {padding-top: 10%;}
#page-3 .chat{display: block;}
#page-3 .chat img {width: 100%;}
#page-3 .txt_box {padding: 5% 10%;}
.question_box .q_select label:has(textarea){width: 100%;}
.question_box .q_select label:has(textarea) textarea{margin: 5% 0 0; padding: 5%; border: 1px solid #d1d1d1; border-radius: 1em;}

/* 4페이지 */
#page-4 {color: #fff; padding-bottom: 25%;}
#page-4 .img-area {text-align: center; margin-bottom: 5%;}
#page-4 .img-area img {width: 70%;}
#page-4 .img-area.q_box{padding-top: 10%;}
#page-4 .notice {padding:0 0 6vh;}

/* 5페이지 */
#page-5 {padding-top: 10%; color: #fff; padding-bottom: 15%;}
#page-5 .img-area {text-align: center; margin-bottom: 5%;}
#page-5 .gage_box {position:absolute;padding:3vh 10% 0;z-index:1;}

/* 개인정보처리방침 관련 */
.ag_box {text-align: center;}
.ag_box .txt_box{padding: 10vh 10% 0; text-align: center;}
.ag_box .txt_box > .btn-agreement{display: block; margin: 2% 0; font-size: 130%; position: absolute; top: 40%; left: 6%; width: 45%; height: 50px; cursor: pointer;}
.ag_box img{width: 100%;}
.ag_box.on{transform: translateY(0%);}
.ag_box > .txt_box {padding:5% 10%;}
.ag_box > .txt_box label {cursor: pointer;}
.ag_box > .txt_box label:not(:last-child) {margin-bottom: 3%;}
.ag_box > .txt_box > span {display:block;margin:0 0 5%;font-weight:400;font-size: clamp(13px, 4vmin, 28px);}

/* 공통-db단 */
/* 1-7.기본 애니메이션 border형 */
.form-group {padding:5% 12%;}
.form-group.ani-line > .item {display: flex; align-items: center;}
.form-group.ani-line > .item + .item {margin-top: 5%;}
.form-group.ani-line > .item .title {width: 30%; display: block;}
.form-group.ani-line > .item .title img {width: 100%;}
.form .inp {border-bottom: 1px dashed #aaa; font-size: 120%; padding: 2% 0; margin-left: 2%; color: #fff;}
.form-group.ani-line > .item > .field {width: 100%; padding: 10px 0; border: 0; border-bottom: 2px solid #9b9b9b; background: transparent; transition: border-color 0.2s; font-size: clamp(12px, 5vmin, 1.3rem); color: #333;}
.form-group.ani-line > .item > .field::placeholder {color: transparent;}
.form-group.ani-line > .item > .field:placeholder-shown + .label {cursor: text; top: 10px; font-size: 1.3rem;}
.form-group.ani-line > .item > .label {display: block; position: absolute; top: 0; transition: 0.2s; font-size: 1rem; color: #9b9b9b;}
.form-group.ani-line > .item > .field:focus {padding-bottom: 10px; font-weight: 700; border-width: 2px; border-bottom: 2px solid #008e54; border-image-slice: 1;}
.form-group.ani-line > .item > .field:focus + .label {position: absolute; top: 0; font-size: 1rem; color: #008e54; font-weight: 700; transition: 0.2s;}
.form-group.ani-line > .item > .focus-bg {width: 100%; height: 100%; position: absolute; top: 0; left: 0; background: rgba(0,0,0,.05); z-index: -1; transform-origin: left; transition: all 0.1s ease;}
.form-group.ani-line > .item > .field:focus + .label + .focus-bg {background: rgba(0,0,0,.02); z-index: 0;}

/* 이벤트기간, 안심문구, 대상 관련 */
.form .description{padding:2% 0 2vh;}

/* cta 버튼 */
.submit{position: relative; padding: 0; width: 80%; margin: 0 auto;}
.submit input[type="image"]{width: 100%;}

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
.btn-agreement {text-align: center; cursor: pointer;}

/* 신청현황 영역 */
.subscribe {display: none;}

@media screen and (max-width: 768px) {
    .form {overflow: hidden; display: flex; flex-direction: column;}
    #page-1, #page-2, #page-3, #page-4 {padding-bottom: 0; height: calc(100vh - 119px);}
    .width90 {width: 90%; margin: 0 auto;}

    /* submit 영역 */
    .form .submit {width: 100%;}
}
@media screen and (max-width: 640px){
    .form .submit input[type="image"]{width: 85%;}
}
@media screen and (max-width: 500px){
    .remaining-text {font-size: 120%;}
    .form-group {padding: 5% 8%;}
}
</style>
<!-- //INCLUDES -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js" integrity="sha512-7eHRwcbYkK4d9g/6tD/mhkf++eoTHwpNM9woBxtPUBWm67zeAfFC+HrdoE2GanKeocly/VxeLvIqwvCdk7qScg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<!-- Link Swiper's CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<!-- Swiper JS -->
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- INCLUDES// -->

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
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>

    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">
		
		<div class="formContents"> 
            <section class="page" id="page-1">
                <div class="poster">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
    
                    <!-- Swiper -->
                    <div class="swiper mySwiper">
                        <div class="swiper-wrapper">
                            <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.jpg"></div>
                            <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.jpg"></div>
                            <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.jpg"></div>
                        </div>
                    </div>
                </div>

                <div class="txt_box">
                    <span class="chat">
                        <button type="image" onclick="show2pg()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png" alt=""></button>
                    </span>
                </div>
                <div class="img-area width60"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
            </section>

			<section class="page" id="page-2">
				<div class="question_box">
					<div class="img-area q_box"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
					<div class="q_select">
						<label><input type="radio" name="tadd1" onclick="setTimeout(show3pg, 100)" value="3~5kg"><img src="//static.resta.co.kr/event/v_${eventSeq}/selet_off_01.png"></label>
						<label><input type="radio" name="tadd1" onclick="setTimeout(show3pg, 100)" value="6~8kg"><img src="//static.resta.co.kr/event/v_${eventSeq}/selet_off_02.png"></label>
						<label><input type="radio" name="tadd1" onclick="setTimeout(show3pg, 100)" value="9~11kg"><img src="//static.resta.co.kr/event/v_${eventSeq}/selet_off_03.png"></label>
						<label><input type="radio" name="tadd1" onclick="setTimeout(show3pg, 100)" value="13kg 이상"><img src="//static.resta.co.kr/event/v_${eventSeq}/selet_off_04.png"></label>
					</div>
				</div>
			</section>

			<section class="page" id="page-3">
				<div class="question_box">
					<div class="img-area q_box"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
					<div class="q_select">
						<label><input type="radio" name="tadd2" onclick="setTimeout(show4pg, 100)" value="상체"><img src="//static.resta.co.kr/event/v_${eventSeq}/selet_off_05.png"></label>
						<label><input type="radio" name="tadd2" onclick="setTimeout(show4pg, 100)" value="하체"><img src="//static.resta.co.kr/event/v_${eventSeq}/selet_off_06.png"></label>
						<label><input type="radio" name="tadd2" onclick="setTimeout(show4pg, 100)" value="전신"><img src="//static.resta.co.kr/event/v_${eventSeq}/selet_off_07.png"></label>
					</div>
				</div>
			</section>

			<section class="page" id="page-4">
				<div class="img-area q_box"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png"></div>
                <div class="btn-agreement">[자세히보기]</div>
				<div class="ag_box">
					<div class="txt_box">
						<label class="chat"><input name="agBox" type="radio" onclick="setTimeout(show5pg, 300)" checked value="Y"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></label>
						<label class="chat"><input name="agBox" type="radio" onclick="windowClose()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_03.png"></label>
					</div>
				</div>
                <div class="description">
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                </div>
			</section>

			<section class="page" id="page-5">
				<!-- db 입력 페이지 -->
				<div class="img-area poster"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>
				<div class="form-group ani-line">
					<div class="item">
                        <span class="title"><img src="//static.resta.co.kr/event/v_${eventSeq}/name_01.png"></span>
						<input type="text" name="name" id="name" class="inp" required autocomplete="off">
					</div>
					<div class="item">
                        <span class="title"><img src="//static.resta.co.kr/event/v_${eventSeq}/age_01.png"></span>
						<input type="tel" name="age" id="age" class="inp" required autocomplete="off" maxlength="2" />
					</div>
					<div class="item">
                        <span class="title"><img src="//static.resta.co.kr/event/v_${eventSeq}/number_01.png"></span>
						<input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11"/>
					</div>
				</div>
                
				<div class="txt_box mt10">
					<div class="submit"><input type="image" onclick="fnForm('form-1');" class="btn_submit" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
				</div>
                <div class="img-area width90"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.png"></div>
				<div class="description bottom">
					<p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
					<span>대상 :  ${resVo.target}</span>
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
	<div class="container bottom">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
	</div>
	</div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
	})

    // 첫번째 페이지
    function show1pg(){    
        const animation01 = gsap.timeline();
        animation01.from('#page-1 .poster', { y: +50, delay: 0.2, opacity: 0, ease: "power1.out"},0);
        animation01.from('#page-1 .chat', { y: +50, delay: 0.4, opacity: 0, ease: "power1.out"},0);
        animation01.from('#page-1 .width60', { y: +50, delay: 0.6, opacity: 0, ease: "power1.out", stagger: 0.1},0);
    }
    show1pg();

    //두번째 페이지
    function show2pg() {
        const animation02 = gsap.timeline();
        animation02.to('#page-1 .poster', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation02.to('#page-1 .txt_box', { x: -100, opacity: 0, delay: 0.4, duration: 0.3, stagger: 0.1, ease: "power1.out"}, 0);
        animation02.to('#page-1 .width60', { x: -100, opacity: 0, delay: 0.4, duration: 0.3, stagger: 0.1, ease: "power1.out"}, 0);
        animation02.to('#page-1', { display: 'none' });
        animation02.to('#page-2', { display: 'block', duration: 0.1 });
        animation02.from('#page-2 .gage_box', {x: +200, opacity: 0, duration: 0.3});
        animation02.from('#page-2 .q_box', {x: +200, opacity: 0, duration: 0.3});
        animation02.from('#page-2 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
    }

    //세번째 페이지
    function show3pg() {
        const animation03 = gsap.timeline();
        animation03.to('#page-2 .gage_box', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation03.to('#page-2 .q_box', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation03.to('#page-2 .question_box .q_select > label', {x: -100, opacity: 0, stagger: 0.1});
        animation03.to('#page-2', { display: 'none' });
        animation03.to('#page-3', { display: 'block', duration: 0.1 });
        animation03.from('#page-3 .gage_box', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-3 .q_box', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-3 .event_main_02', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-3 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
        animation03.from('#page-3 .chat', {x: +200, opacity: 0, duration: 0.3});
    }

    //네번째 페이지
    function show4pg() {
        const animation03 = gsap.timeline();
        animation03.to('#page-3 .gage_box', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation03.to('#page-3 .q_box', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation03.to('#page-3 .question_box .q_select > label', {x: -100, opacity: 0, stagger: 0.1});
        animation03.to('#page-3', { display: 'none' });
        animation03.to('#page-4', { display: 'block', duration: 0.1 });
        animation03.from('#page-4 .gage_box', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-4 .q_box', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-4 .btn-agreement', {x: +200, opacity: 0, duration: 0.3});
        animation03.from('#page-4 .chat', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
        animation03.from('#page-4 .description', {x: +200, opacity: 0, duration: 0.3});
    }

    // 마지막 페이지
    function show5pg(){
        const animation04 = gsap.timeline();
        animation04.to('#page-4 .gage_box', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation04.to('#page-4 .q_box', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation04.to('#page-4 .btn-agreement', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation04.to('#page-4 .chat', { x: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation04.to('#page-4 .description', {x: -100, opacity: 0, stagger: 0.1});
        animation04.to('#page-4', { display: 'none', duration: 0.1 });
        animation04.to('#page-5', { display: 'block', duration: 0.1 });
        animation04.from('#page-5 .poster', {x: +200, opacity: 0, duration: 0.3});
        animation04.from('#page-5 .ani-line', {x: +200, opacity: 0, duration: 0.3});
        animation04.from('#page-5 .submit', {x: +200, opacity: 0, duration: 0.3});
        animation04.from('#page-5 .width90', {x: +200, opacity: 0, duration: 0.3});
        animation04.from('#page-5 .description.bottom', {x: +200, opacity: 0, duration: 0.3});
    }

    //설문 클릭시 on/off
    $('input[name*="add"]').on('click', function(){
        // add 설문을 클릭했다면
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
    });

    function windowClose() {     
        alert('미동의 시 설문에 참여 하실 수 없습니다.');
    }

    //슬라이드
    var swiper = new Swiper(".mySwiper", {
        slidesPerView: 1,  // 슬라이드 크기에 따라 자동 조정
        centeredSlides: true,    // 슬라이드를 항상 가운데 정렬
        loop: true,              // 무한 루프
        autoplay: {
            delay: 3000,           // 3초마다 자동 이동
            disableOnInteraction: false, // 유저가 터치해도 자동 재생 유지
        },
    });

	//submit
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
		
		let selectedRadio2 = procForm.querySelector('input[name="tadd2"]:checked');
		if (!selectedRadio2) {
			alert("연령 항목을 선택해주세요.");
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
			,'age': '나이'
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