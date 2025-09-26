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
input{letter-spacing: -1px; font-family: 'Pretendard', sans-serif;}
button{margin: 0; padding: 0; background-color: transparent; border: none; cursor: pointer;}

#form-1 {display: flex; flex-grow: 1; flex-direction: column; height: 100%;}
#wrap{max-width: 600px; letter-spacing: -1px; font-family: 'Pretendard', sans-serif;overflow: hidden; display: flex; flex-direction: column;}
.form{display: flex; flex-grow: 1; flex-direction: column; height: 100%;}
.page:not(#page-1){display:none;}
.pointColor{color: #ff5390;}
section {position: relative; z-index: 1; flex-grow: 1;}
.form .formContents {display: flex; flex-direction: column; flex-grow: 1;}

.icon_box {padding:8% 10% 0;}
.icon_box .icon{width:15%;margin:0 auto;transform: translateY(0%); animation: animate__floundering 1.5s cubic-bezier(.49,.16,.32,.86) infinite;}
.icon_box .shadow{width:20%;margin:2% auto 0;}
@keyframes animate__floundering { 50% {transform: translateY(-15%);} }

.page-1 {position:relative;}
/* popup */
.popup_box {display: none;position: fixed;bottom: -100%;left: 50%;transform: translateX(-50%);width: 100%;max-width: 600px;background: #fff;border-radius: 40px 40px 0 0;z-index: 890;transition: bottom 0.5s ease-in-out;}
.popup_box .close_btn {position:absolute; top:5%; right:5%; width:3%;}
.popup_box .close_btn img{width:100%;}
.popup_box .popup_bar{position:absolute; top:-6%; left:50%; transform: translateX(-50%); width:15%; padding:1% 0; background:#fff; border-radius:50px;}
.popup_box .inner {position:relative;padding:10% 0 0;}
.popup_box .inner .popup_title{padding: 3% 4%;text-align: center; font-size:230%; line-height: 1.2;}
.popup_box .btn_box{display:flex; justify-content:center; gap:3%;padding:5% 10%;}
.popup_box .btn_box .btn_disagree img {width:100%;}
.popup_box .btn_box .btn_agree img {width:100%;}

/* paging */
.page .paging{display: flex; justify-content: space-between; gap: 2%; padding: 3% 7% 5%;}
.page .paging button{width: 48%; box-sizing: border-box;}
.page .paging button img{width:100%;}
.page .paging button a{display:block;}

/* add 설문 */
.desc-txt {font-size: 210%; text-align: center; padding: 3% 0; font-weight: 500; line-height: 1.4;}
.question_box .question{font-size: 210%; text-align: center; padding: 3% 0; font-weight: 600; line-height: 1.4;}
.question_box .q_select{display: flex; flex-direction: row; justify-content: center; align-items: center; gap:3%; padding: 5% 5% 10%;}
.question_box .q_select label{width: 49%; margin-bottom: 0.8125rem;}
.question_box .q_select label img{width: 100%;}

/* db단 */
/* #page-3 .question_box .question{padding: 1% 0 0;} */
.form-group {display: grid; gap: 10px; width: 70%; margin: 0 auto;}
.form-group > .item {background: #ededed; border-radius: .5em; text-align: center;}
.form-group > .item .inp{padding: 4% 0; text-align: center; font-size: 170%; border-radius: 0.625rem;}
.form-group > .item .label{padding: 5% 4%;}

/* cta 버튼 */
.form .submit{width: 70%; margin: 0 auto;}
.form .submit input[type="image"]{width: 100%;}

/* .form .agBox{font-size: 100%;color:#b0b0b0;} */
.form .description{padding: 3% 0 10%;}
.form .description p,
.form .description span,
.form .description .ad_txt {font-size: 80%; padding: 0; font-weight: 400;}

/* 게이지 영역 */
.gage-box {display: flex; align-items: center; justify-content: center; gap: 2%; padding: 0 5% 10%; box-sizing: border-box; position: relative; max-width: 600px; z-index: 9; background-color: #fff; overflow: hidden; display: none;}
.gage-box span {display: block;}
.gage-box .percent {color: #ff5390; font-size: 130%; font-weight: 700;}
.gage-box .gage-bg {background: #e9e9e9; height: 1em; border-radius: 2em;}
.gage-box .gage-bar {background: #ff5390; width: 0; height: 100%; border-radius: 2em;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 65%; max-width: 500px; box-sizing: border-box; border-radius: 0.3em; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (max-width: 500px){
    .popup_box{border-radius: 20px 20px 0 0;}
    .form-group{gap: 5px; width: 80%;}
    .form .submit{width: 80%;}
    .agreeModalBox {padding: 12% 4% 5%; width: 95%;} /* 모달창 */
    .popup_box .inner .popup_title {font-size: 180%;}
    .question_box .question {font-size: 170%;}
}
@media screen and (max-width: 415px){
}
@media screen and (max-width: 375px){
}

.full-height {height: calc(var(--vh, 1vh) * 100); height: 100dvh;}

</style>
<div class="overlay"></div>
<div class="agreeModalBox">
    <div class="closeBtn">X</div>          
    <div class="newAgreement">
        <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" target="_blank">개인정보처리방침</a></div>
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
<div id="wrap" class="full-height"> 
	<div class="container">		
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <audio id="location" playsinline="" src="//static.resta.co.kr/event/v_${eventSeq}/audio_01.mp3" type="audio/mp3"></audio> 
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="container">
            <div class="icon_box">
                <div class="img-area icon"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_01.png"></div>
            </div>
        </div>
		<div class="formContents "> 
            <div class="popup_box">
                <div class="inner">
                    <div class="popup_title agBox">
                        안내를 위한 <a href="#" class="agree_txt">개인정보처리방침</a> 에<br>동의해 주세요
                    </div>
                    <a href="javascript:void(0)" class="close_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/close.png"></a>
                    <div class="btn_box">
                        <a href="javascript:void(0)" class="btn_disagree"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03.png"></a>
                        <a href="javascript:void(0)" class="btn_agree"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04.png"></a>
                        <input type="hidden" name="agBox" value="Y" checked>
                    </div>
                </div>
            </div>
            <section class="page" id="page-1">
                <div class="desc-txt">
                    <b>아래 항목을 선택</b>하시면<br>안내 받을 수 있습니다.
                </div>
                <div class="paging">
                    <div class="next-btn img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></div>
                    <div class="next-btn img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></div>
                </div>
			</section>


			<section class="page" id="page-2">
                <div class="question_box">
                    <div class="question">기억력 저하 또는<br>집중력 저하를 자주 느낀다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd1[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-3">
                <div class="question_box">
                    <div class="question">목에 불편감이나 이물감이 자주 있다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd1[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-4">
                <div class="question_box">
                    <div class="question">편두통 또는 두통이 자주 있다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd1[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-5">
                <div class="question_box">
                    <div class="question">자가면역질환(하시모토, 루푸스 등)<br>진단을 받은 적이 있거나 항체 양성이 있다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd1[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-6">
                <div class="question_box">
                    <div class="question">우울감이나 정서적 기복이 크다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd1[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-7">
                <div class="question_box">
                    <div class="question">장염이나 감기를 자주 앓는다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd2[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-8">
                <div class="question_box">
                    <div class="question">상처 회복이 느리거나 멍이 잘 든다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd2[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-9">
                <div class="question_box">
                    <div class="question">손발이 항상 차고 부종이 있다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd2[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-10">
                <div class="question_box">
                    <div class="question">탈모가 심하거나 손톱이 잘 깨진다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd2[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-11">
                <div class="question_box">
                    <div class="question">생리불순 또는 생리통이 심하다. (여)</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd2[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-12">
                <div class="question_box">
                    <div class="question">관절통 또는 근육통이 잦다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd3[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd3[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-13">
                <div class="question_box">
                    <div class="question">피부가 건조하고 거칠다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd3[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd3[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-14">
                <div class="question_box">
                    <div class="question">소화불량이나 변비가 자주 있다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd3[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd3[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-15">
                <div class="question_box">
                    <div class="question">기초대사량이 떨어져<br>살이 잘 찌고 빠지지 않는다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd3[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd3[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-16">
                <div class="question_box">
                    <div class="question">고지혈증 진단을 받았거나<br>콜레스테롤 수치가 높은 편이다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd3[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd3[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-17">
                <div class="question_box">
                    <div class="question">하루 에너지가 저녁 전에 방전된다,<br>저녁 이전부터 무기력하다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd4[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd4[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-18">
                <div class="question_box">
                    <div class="question">성장속도가 또래에 비해 느리다. (소아)</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd4[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd4[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-19">
                <div class="question_box">
                    <div class="question">추위를 매우 심하게 탄다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd4[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd4[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-20">
                <div class="question_box">
                    <div class="question">갑상선종 또는<br>갑상선 비대 진단을 받은 적이 있다.</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd4[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd4[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-21">
                <div class="question_box">
                    <div class="question">임신이 잘 되지 않고<br>반복적인 유산 경험이 있다. (여)</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd4[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd4[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-22">
                <div class="question_box">
                    <div class="question">유방·자궁·난소 관련 질환이 있거나<br>수술한 적이 있다.(여)</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd5[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd5[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-23">
                <div class="question_box">
                    <div class="question">전립선 비대증 진단 또는<br>빈뇨·잔뇨 등 증상이 있다. (남)</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd5[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd5[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>
			<section class="page" id="page-24">
                <div class="question_box">
                    <div class="question">요오드 섭취를 제한 중이다.<br>(채식/요오드 미강화 소금 사용 등)</div>
					<div class="q_select">
                        <label><input type="checkbox" name="tadd5[]" value="예"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd5[]" value="아니오"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
					</div>
				</div>
			</section>

			<section class="page" id="page-25">
                <div class="question_box">
                    <div class="question"><b>자가진단 결과</b>를 문자로 받아보시려면<br><span class="pointColor">연락처를 입력</span>해 주세요.</div>
                </div>
                <div class="form-group">
                    <div class="item">
                        <input type="hidden" name="name" id="name" value="김경동">
                        <input type="tel" name="phone" id="phone" value="" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
                    </div>
                </div>
                
                <div class="submit"><input type="image" onclick="fnForm('form-1')" value="" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
		
                <div class="description">
                    <p id="event-period"></p>
					<div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 : ${resVo.target} </span>
				</div>
			</section>
            <div class="gage-box">
                <span class="percent">0%</span>
                <span class="gage-bg"><span class="gage-bar"></span></span>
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

    <div class="container">  
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>	 -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();
        initDate();
	});

    // full-height
    function setRealHeight() {
        const realHeight = window.visualViewport?.height || window.innerHeight;
        const vh = realHeight * 0.01;
        document.documentElement.style.setProperty('--vh', `${vh}px`);
    }

    window.addEventListener('DOMContentLoaded', setRealHeight);
    window.visualViewport?.addEventListener('resize', setRealHeight);
    window.addEventListener('resize', setRealHeight);

    const $popup = $('.popup_box');
    const $overlay = $('.overlay');
    const $agreeModal = $('.agreeModalBox');

    //게이지 처리
    function updateProgressBar() {
        const $gageBar = $('.gage-bar');
        const $percentText = $('.percent');
        const $gageBox = $('.gage-bg');  // 게이지의 실제 너비 기준 부모 요소
        const totalQuestions = 23;

        const checkedCount = $('input[name^="tadd"]:checked').length;

        // 부모의 실제 너비 가져오기 (px 단위)
        const parentWidth = $gageBox.width();

        // 퍼센트 계산
        const percent = Math.round((checkedCount / totalQuestions) * 100);

        // 너비 계산
        const barWidth = Math.round((parentWidth * checkedCount) / totalQuestions);

        // 적용
        $gageBar.css({
            width: barWidth + 'px',
            transition: 'width 0.5s ease'
        });
        $percentText.text(percent + '%');
    }

    //페이지 이동 처리
    let isAnimating = false;
    $('.btn_agree, input[name^="tadd"]:checkbox').on('click', function (e) {

        if (isAnimating) {
            e.preventDefault();
            e.stopPropagation();
            return;
        }

        isAnimating = true;

        // ✅ 클릭 방지: 버튼, 체크박스 일시 비활성화
        $('.btn_agree, input[name^="tadd"]:checkbox').prop('disabled', true);


        setTimeout(() => {
            const currentPage = $('.page:visible');
            const nextPage = currentPage.next();
        
            // 현재 페이지 숨김
            currentPage.hide();

            // 다음 페이지 초기 상태
            nextPage.css({
                display: 'block',
                position: 'relative',
                top: '100vh',
                opacity: 0
            });

            // 슬라이드 애니메이션
            nextPage.animate({
            top: '0',
            opacity: 1
            }, 500, function () {
                isAnimating = false;

                // ✅ 애니메이션 완료 후 다시 활성화
                $('.btn_agree, input[name^="tadd"]:checkbox').prop('disabled', false);

                const pageId = nextPage.attr('id'); // ex: page-6
                const pageNum = parseInt(pageId?.split('-')[1]);

                if (pageNum === 1 || pageNum === 25) {
                    $('.gage-box').hide();
                } else {
                    $('.gage-box').show();
                    updateProgressBar();
                }
            });
        }, 50); // 클릭 후 잠깐 딜레이
    });


    // 설문 on/off
    $('input[name*=tadd]').bind('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // next-btn 처리
    $('.next-btn').on('click', function () {
        // 이미지 경로 변경: _off → _on
        const $img = $(this).find('img');
        const src = $img.attr('src');
        if (src.includes('_off')) {
            $img.attr('src', src.replace('_off', '_on'));
        }

        // 팝업 애니메이션
        $overlay.fadeIn();
        $popup.show().css('bottom', '-100%').animate({
            bottom: '0'
        }, 500);
    });

    $('.btn_disagree').on('click', () => {
        alert('미동의 시 설문에 참여 하실 수 없습니다.');
    });

    $('.btn_agree').on('click', () => {
        $popup.animate({ bottom: '-100%' }, 500, () => {
            $popup.hide();
            $overlay.fadeOut();
        });
    });

    $('.agree_txt').on('click', () => {
        $agreeModal.fadeIn();
        $overlay.fadeIn();
    });

    $('.agreeModalBox .closeBtn').on('click', () => {
        $agreeModal.fadeOut();
        $overlay.fadeOut();
    });

    $('.popup_box .close_btn, .overlay').on('click', () => {
        $popup.animate({ bottom: '-100%' }, 500, () => {
            $overlay.fadeOut();
        });
    });

    let checkedValues1 = [];
    // 선택 값 출력
    $('input[name="tadd1[]"]').on('change', function() {
        // 선택된 체크박스들의 value 값 배열로 가져오기
        checkedValues1 = $('input[name="tadd1[]"]:checked').map(function() {
            return $(this).val();
        }).get();
    });

    let checkedValues2 = [];
    // 선택 값 출력
    $('input[name="tadd2[]"]').on('change', function() {
        // 선택된 체크박스들의 value 값 배열로 가져오기
            checkedValues2 = $('input[name="tadd2[]"]:checked').map(function() {
                return $(this).val();
            }).get();
        });

    let checkedValues3 = [];
    // 선택 값 출력
    $('input[name="tadd3[]"]').on('change', function() {
        // 선택된 체크박스들의 value 값 배열로 가져오기
            checkedValues3 = $('input[name="tadd3[]"]:checked').map(function() {
                return $(this).val();
            }).get();
        });

    let checkedValues4 = [];
    $('input[name="tadd4[]"]').on('change', function() {
    // 선택된 체크박스들의 value 값 배열로 가져오기
        checkedValues4 = $('input[name="tadd4[]"]:checked').map(function() {
            return $(this).val();
        }).get();
    });

    let checkedValues5 = [];
    $('input[name="tadd5[]"]').on('change', function() {
    // 선택된 체크박스들의 value 값 배열로 가져오기
        checkedValues5 = $('input[name="tadd5[]"]:checked').map(function() {
            return $(this).val();
        }).get();
    });

    function fnForm(formId){
        /* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		if (!checkedValues1.length >= 1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = checkedValues1;
		}

		if (!checkedValues2.length >= 1) {
			alert("설문2 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = checkedValues2;
		}

		if (!checkedValues3.length >= 1) {
			alert("설문3 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add3']").value = checkedValues3;
		}
		
		if (!checkedValues4.length >= 1) {
			alert("설문4 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add4']").value = checkedValues4;
		}

		if (!checkedValues5.length >= 1) {
			alert("설문5 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add5']").value = checkedValues5;
		}
		
		const add21 = procForm.querySelector("input[name='add1']").value;
		const add22 = procForm.querySelector("input[name='add2']").value;
		const add23 = procForm.querySelector("input[name='add3']").value;
		const add24 = procForm.querySelector("input[name='add4']").value;
		const add25 = procForm.querySelector("input[name='add5']").value;

		const combined = add21 + ',' + add22 + ',' + add23 + ',' + add24 + ',' + add25; // 두 개를 하나로 합침

		let counter = 1;
		const result = combined.replace(/[^,]+/g, function(match) {
			return (counter++) + ':' + match.trim();
		});

		
		procForm.querySelector("input[name='add1']").value = result;
		procForm.querySelector("input[name='add2']").value = "";
		procForm.querySelector("input[name='add3']").value = "";
		procForm.querySelector("input[name='add4']").value = "";
		procForm.querySelector("input[name='add5']").value = "";

		var required = {
			'name': '이름'
			//,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			//,'add2': '설문2'
			//,'add3': '설문3'
			//,'add4': '설문4'
			//,'add5': '설문5'
			,'agBox': '개인정보'
		};

	
		validateForm(procForm, required);
	}
</script>