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
#form-1 {background-color: #fff; flex-grow: 1;}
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
#page-1 .chat img {width: 100%;}
#page-1 .txt_box {padding: 4.3% 17% 4.2%;}
#page-1 video {display: block; width: 46.4%; height: 100%;}

.form .description.bottom {margin-top: 2%; margin-bottom: 11%;}
.form .description .ad_txt {margin: 0 auto; padding: 0.5% 0; font-size: 125%; font-weight: 500; letter-spacing: -1.2px; text-align: center; color: #1c1c1c;}
.form .description p, 
.form .description span {margin: 0 auto; padding: 0; font-size: 75%; font-weight: 500; font-stretch: normal; font-style: normal; line-height: normal; letter-spacing: -0.72px; text-align: center; color: #1c1c1c;}

.desc-box .video-bg {position: relative; display: none; visibility: hidden; opacity: 0; transition: opacity 0.3s;}
.desc-box .video-bg.active {visibility: visible; opacity: 1;}
.desc-box .video-bg:nth-child(1) {display: block; visibility: visible; opacity: 1;}
.desc-box .video-bg video {position: absolute; top: 0; left: 2%;}
.img-area.q-img {margin: 5.4% auto 4.1%; text-align: center;}
.img-area.q-img img {height: 100%; width: auto; max-height: 44px;}
.q-box {display: flex; padding: 0 2.2%; gap: 2%;}

/* 2페이지 */
#page-2 .img-area {text-align: center; margin-bottom: 3%;}
#page-2 .question_box {padding-top: 10%;}
#page-2 .item {border-radius: 10px;border: solid 1px #4c44ba; background-color: #fbfbfb;}
#page-2 input::placeholder {color: #c3c3c3;}
#page-2 .item input {color: #111;}

.form .table_box {width: 82%;}
.form .table_box.noHaveLabel table td input {font-size: 190%; line-height: 1.87; letter-spacing: -0.6px; text-align: center;}
.form .table_box.noHaveLabel table td input::placeholder {
	font-size: 80%;
	font-weight: 600;
	color: #989898;
}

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
.form .inp {font-size: 280%; padding: 4.5% 3%; margin-left: 2%; color: #000;}
.form tr:last-child .inp {padding: 2.3% 3%;}
.form-group.ani-line > .item > .field {width: 100%; padding: 10px 0; border: 0; border-bottom: 2px solid #9b9b9b; background: transparent; transition: border-color 0.2s; font-size: clamp(12px, 5vmin, 1.3rem); color: #333;}
.form-group.ani-line > .item > .field::placeholder {color: transparent;}
.form-group.ani-line > .item > .field:placeholder-shown + .label {cursor: text; top: 10px; font-size: 1.3rem;}
.form-group.ani-line > .item > .label {display: block; position: absolute; top: 0; transition: 0.2s; font-size: 1rem; color: #9b9b9b;}
.form-group.ani-line > .item > .field:focus {padding-bottom: 10px; font-weight: 700; border-width: 2px; border-bottom: 2px solid #008e54; border-image-slice: 1;}
.form-group.ani-line > .item > .field:focus + .label {position: absolute; top: 0; font-size: 1rem; color: #008e54; font-weight: 700; transition: 0.2s;}
.form-group.ani-line > .item > .focus-bg {width: 100%; height: 100%; position: absolute; top: 0; left: 0; background: rgba(0,0,0,.05); z-index: -1; transform-origin: left; transition: all 0.1s ease;}
.form-group.ani-line > .item > .field:focus + .label + .focus-bg {background: rgba(0,0,0,.02); z-index: 0;}

#page-2 .submit {max-width: 467px;}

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
.btn-agreement {text-align: center; cursor: pointer; width: max-content; margin: 0 auto;}

/* 신청현황 영역 */
.subscribe {display: none;}

@media screen and (max-width: 768px) {
    /* submit 영역 */
    .form .submit {width: 100%;}
	.img-area.q-img {padding: 0 3%;}
	.img-area.q-img img {max-height: 30px;}
}
@media screen and (max-width: 640px){
    .form .submit input[type="image"]{width: 85%;}
}
@media screen and (max-width: 560px){
    .img-area.q-img img {max-height: 25px;}
}
@media screen and (max-width: 500px){
    .remaining-text {font-size: 120%;}	
    .form-group {padding: 5% 8%;}
	#page-2 .submit {max-width: 300px;}
	.form .description .ad_txt {font-size: 100%;}
	.form .table_box.noHaveLabel table td input {font-size: 150%;}
    .form-group {padding: 4% 8% 5%;}
    .form-group.ani-line > .item + .item {margin-top: 3.5%;}
}
@media screen and (max-width: 430px){
	.form .table_box.noHaveLabel table td input {font-size: 110%; }
	.form .table_box table th, .form .table_box table td {
	    height: 20px;
	}
	.img-area.q-img img {max-height: 22px;}
}
@media screen and (max-width: 375px){
	.img-area.q-img img {max-height: 20px;}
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
    <!-- 남은 인원 카운트다운 -->
    <!-- <div class="container-top">
        <div class="icon"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_01.png"></div>
        <div class="remaining-text"><b>최대 혜택</b> <span id="remaining-num"></span>명 남았습니다.</div>
    </div> -->

    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8"> 
		
		<div class="formContents"> 
            <section class="page" id="page-1">
                 <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                 <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
                 
                 <div class="desc-box">
					<div class="video-bg">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_00.jpg"></div>
                        <video class="video" playsinline="" muted="" src="//static.resta.co.kr/event/v_${eventSeq}/video_00.mp4" type="video/mp4"></video>
                        <audio id="location" playsinline><source src="//static.resta.co.kr/event/v_${eventSeq}/audio_01.mp3" type="audio/mp3"></source></audio> 
                    </div>
					
                    <div class="video-bg">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_01.jpg"></div>
                        <video class="video" playsinline="" muted="" src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
                        <audio id="location" playsinline><source src="//static.resta.co.kr/event/v_${eventSeq}/audio_02.mp3" type="audio/mp3"></source></audio> 
                    </div>
                    
                    <div class="video-bg">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_02.jpg"></div>
                        <video class="video" playsinline="" muted="" src="//static.resta.co.kr/event/v_${eventSeq}/video_02.mp4" type="video/mp4"></video>
                        <audio id="location" playsinline><source src="//static.resta.co.kr/event/v_${eventSeq}/audio_03.mp3" type="audio/mp3"></source></audio> 
                    </div>

                    <div class="video-bg">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_03.jpg"></div>
                        <video class="video" playsinline="" muted="" src="//static.resta.co.kr/event/v_${eventSeq}/video_03.mp4" type="video/mp4"></video>
                        <audio id="location" playsinline><source src="//static.resta.co.kr/event/v_${eventSeq}/audio_04.mp3" type="audio/mp3"></source></audio> 
                    </div>
                </div>
                
                <div class="img-area q-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
				 
				<div class="q-box">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01.png"></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02.png"></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03.png"></div>
                </div>
				 
				 
				<div class="ag_box">
					<div class="txt_box">
						<button type="image" onclick="show2pg()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png" alt=""></button>
					</div>
				</div>
                <div class="description">
                    <div class="ad_txt">혜택 제공을 위한 개인정보 처리방침에 동의해주세요.
						<div class="btn-agreement">[자세히보기]</div>
					</div>
                </div>
				
				<div class="description bottom">
					<p id="event-period"></p>
					<span id="target">대상 : ${resVo.target}</span>
				</div>
            </section>

			<section class="page formGroup" id="page-2">
                
                <div class="img-area q-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.png"></div>

				<!-- db 입력 페이지 -->
                <div class="table_box rowBorder rowRadius rowMerge noHaveLabel">
                        <table>
                            <tbody>
                                <tr>
                                    <td><input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름"></td>
                                    <td><input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이"></td>
                                </tr>
                                <tr>
                                    <td colspan="2"><input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호"></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

				<div class="txt_box mt10">
					<div class="submit"><input type="image" onclick="fnForm('form-1');" class="btn_submit" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
				</div>
				<div class="description bottom">
					<p id="event-period"></p>
					<span id="target">대상 : ${resVo.target}</span>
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
	<div class="container bottom">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
	</div>
    <div class="subscribe" data-limit=""></div>
	</div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    $(document).on('keydown', function(e) {
        if (e.key === 'Enter' || e.keyCode === 13) {
            e.preventDefault(); // 기본 동작 차단 (버튼 클릭, form submit 등)
            return false;       // 추가적으로 이벤트 전파 중단
        }
    });

    // $('.video-bg').hide().eq(0).show();

    let hasPlayed = false;

    // 첫 클릭 시 자동 재생 (예외: 버튼 또는 q-box 클릭)
    $('#wrap').on('click.initialPlay', function(e) {
        if (
            $(e.target).closest('.q-box .img-area, button[type="image"]').length
        ) return;

        if (!hasPlayed) {
            playMedia(0);
            hasPlayed = true;
            $(document).off('click.initialPlay');
        }
    });

    // q-box 클릭 시 해당 미디어 재생
    $('.q-box .img-area').on('click', function() {
        playMedia($(this).index() + 1);
    });

    // ✅ 공통 함수: 특정 index의 영상/음성 재생
    function playMedia(index) {
        stopAllMedia();
        $('.video-bg').removeClass('active').eq(index).addClass('active');

        const video = $('.video-bg').eq(index).find('video')[0];
        const audio = $('.video-bg').eq(index).find('audio')[0];

        if (video) video.play();
        if (audio) audio.play();
    }

    // ✅ 공통 함수: 모든 미디어 정지 및 초기화
    function stopAllMedia() {
        $('.video-bg video, .video-bg audio').each(function() {
            this.pause();
            this.currentTime = 0;
        });
    }
	
    let show2pgCalled = false; 
    
    //두번째 페이지
    function show2pg() {
		$('.video-bg').hide().eq(0).show();

        // 모든 비디오 정지 및 재생위치 초기화
        $('.video-bg video').each(function() {
            this.pause();
            this.currentTime = 0;
        });

        // 모든 오디오 정지 및 재생위치 초기화
        $('.video-bg audio').each(function() {
            this.pause();
            this.currentTime = 0;
        });

        const $firstVideo = $('.video-bg').eq(0).find('video');
        const $firstAudio = $('.video-bg').eq(0).find('audio');

        setTimeout(() => {
            if ($firstVideo.length) $firstVideo[0].play();
            if ($firstAudio.length) $firstAudio[0].play();
        }, 500);

        $(document).off('click.initialPlay'); // 한 번 실행 후 해제

        const animation02 = gsap.timeline();
        animation02.to('#page-1 .ag_box', { display: 'none'}, 0);
        animation02.to('#page-1 .description', {display: 'none'}, 0);
        animation02.to('#page-1 .description.bottom', { display: 'none'}, 0);
        animation02.to('#page-1 .q-img', { display: 'none'}, 0);
        animation02.to('#page-1 .q-box', { display: 'none'}, 0);
        animation02.to('#page-2', { display: 'block', duration: 0.1 });
        animation02.from('#page-2 .gage_box', {x: +200, opacity: 0, duration: 0.3});
        animation02.from('#page-2 .q_box', {x: +200, opacity: 0, duration: 0.3});
        animation02.from('#page-2 .question_box .q_select > label', {x: +200, opacity: 0, duration: 0.3, stagger: 0.1});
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
			// ,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}

</script>