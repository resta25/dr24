
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
* {letter-spacing: -0.04em; box-sizing: border-box; font-family: 'Pretendard', sans-serif;}
body {font-size: 10px;}

:root {
    --common-border-radius: 1.1em;

    --bar-arrow-color: #7e6ee8;
}

/* twentytwenty CSS */
.twentytwenty-bg {padding: 0 3em; background: linear-gradient(to bottom, #fff 50%, #ffe5f4 50%);}
.twentytwenty-wrapper {overflow: hidden; -webkit-background-clip: padding-box, border-box !important; border-radius: 2em; border: 0.3em solid transparent; background-origin: border-box; background: linear-gradient(135deg, #ff58b6, #965dff);}
.twentytwenty-horizontal .twentytwenty-handle:before,
.twentytwenty-horizontal .twentytwenty-handle:after,
.twentytwenty-vertical .twentytwenty-handle:before,
.twentytwenty-vertical .twentytwenty-handle:after {background: #fff;}

.twentytwenty-horizontal .twentytwenty-handle:before, .twentytwenty-horizontal .twentytwenty-handle:after, .twentytwenty-vertical .twentytwenty-handle:before, .twentytwenty-vertical .twentytwenty-handle:after {
  content: " ";
  display: block;
  background: white;
  position: absolute;
  z-index: 30;
  -webkit-box-shadow: 0px 0px 12px rgba(51, 51, 51, 0.5);
  -moz-box-shadow: 0px 0px 12px rgba(51, 51, 51, 0.5);
  box-shadow: 0px 0px 12px rgba(51, 51, 51, 0.5); }

.twentytwenty-horizontal .twentytwenty-handle:before, .twentytwenty-horizontal .twentytwenty-handle:after {
  width: 3px;
  height: 9999px;
  left: 50%;
  margin-left: -1.5px; }

.twentytwenty-vertical .twentytwenty-handle:before, .twentytwenty-vertical .twentytwenty-handle:after {
  width: 9999px;
  height: 3px;
  top: 50%;
  margin-top: -1.5px; }

.twentytwenty-before-label, .twentytwenty-after-label, .twentytwenty-overlay {
  position: absolute;
  top: 0;
  width: 100%;
  height: 100%; }

.twentytwenty-before-label, .twentytwenty-after-label, .twentytwenty-overlay {
  -webkit-transition-duration: 0.5s;
  -moz-transition-duration: 0.5s;
  transition-duration: 0.5s; }

.twentytwenty-before-label, .twentytwenty-after-label {
  -webkit-transition-property: opacity;
  -moz-transition-property: opacity;
  transition-property: opacity; }

.twentytwenty-before-label:before, .twentytwenty-after-label:before {
  color: white;
  font-size: 13px;
  letter-spacing: 0.1em; }

.twentytwenty-before-label:before, .twentytwenty-after-label:before {
  position: absolute;
  background: rgba(255, 255, 255, 0.2);
  line-height: 38px;
  padding: 0 20px;
  -webkit-border-radius: 2px;
  -moz-border-radius: 2px;
  border-radius: 2px; }

.twentytwenty-horizontal .twentytwenty-before-label:before, .twentytwenty-horizontal .twentytwenty-after-label:before {
  top: 50%;
  margin-top: -19px; }

.twentytwenty-vertical .twentytwenty-before-label:before, .twentytwenty-vertical .twentytwenty-after-label:before {
  left: 50%;
  margin-left: -45px;
  text-align: center;
  width: 90px; }

.twentytwenty-left-arrow, .twentytwenty-right-arrow, .twentytwenty-up-arrow, .twentytwenty-down-arrow {
  width: 0;
  height: 0;
  border: 6px inset transparent;
  position: absolute; }

.twentytwenty-left-arrow, .twentytwenty-right-arrow {
  top: 50%;
  margin-top: -6px; }

.twentytwenty-up-arrow, .twentytwenty-down-arrow {
  left: 50%;
  margin-left: -6px; }

.twentytwenty-container {
  -webkit-box-sizing: content-box;
  -moz-box-sizing: content-box;
  box-sizing: content-box;
  z-index: 0;
  overflow: hidden;
  position: relative;
  -webkit-user-select: none;
  -moz-user-select: none;
  -ms-user-select: none; }
  .twentytwenty-container img {
    width: 100%;
    max-width: 100%;
    position: absolute;
    top: 0;
    display: block; }
  .twentytwenty-container.active .twentytwenty-overlay, .twentytwenty-container.active :hover.twentytwenty-overlay {
    background: rgba(0, 0, 0, 0); }
    .twentytwenty-container.active .twentytwenty-overlay .twentytwenty-before-label,
    .twentytwenty-container.active .twentytwenty-overlay .twentytwenty-after-label, .twentytwenty-container.active :hover.twentytwenty-overlay .twentytwenty-before-label,
    .twentytwenty-container.active :hover.twentytwenty-overlay .twentytwenty-after-label {
      opacity: 0; }
  .twentytwenty-container * {
    -webkit-box-sizing: content-box;
    -moz-box-sizing: content-box;
    box-sizing: content-box; }

.twentytwenty-before-label {
  opacity: 0; }
  .twentytwenty-before-label:before {
    content: attr(data-content); }

.twentytwenty-after-label {
  opacity: 0; }
  .twentytwenty-after-label:before {
    content: attr(data-content); }

.twentytwenty-horizontal .twentytwenty-before-label:before {
  left: 10px; }

.twentytwenty-horizontal .twentytwenty-after-label:before {
  right: 10px; }

.twentytwenty-vertical .twentytwenty-before-label:before {
  top: 10px; }

.twentytwenty-vertical .twentytwenty-after-label:before {
  bottom: 10px; }

.twentytwenty-overlay {
  -webkit-transition-property: background;
  -moz-transition-property: background;
  transition-property: background;
  background: rgba(0, 0, 0, 0);
  z-index: 25; }
  .twentytwenty-overlay:hover {
    background: rgba(0, 0, 0, 0.5); }
    .twentytwenty-overlay:hover .twentytwenty-after-label {
      opacity: 1; }
    .twentytwenty-overlay:hover .twentytwenty-before-label {
      opacity: 1; }

.twentytwenty-before {
  z-index: 20; }

.twentytwenty-after {
  z-index: 10; }

.twentytwenty-handle {
  height: 38px;
  width: 38px;
  position: absolute;
  left: 50%;
  top: 50%;
  margin-left: -22px;
  margin-top: -22px;
  border: 3px solid white;
  -webkit-border-radius: 1000px;
  -moz-border-radius: 1000px;
  border-radius: 1000px;
  -webkit-box-shadow: 0px 0px 12px rgba(51, 51, 51, 0.5);
  -moz-box-shadow: 0px 0px 12px rgba(51, 51, 51, 0.5);
  box-shadow: 0px 0px 12px rgba(51, 51, 51, 0.5);
  z-index: 40;
  cursor: pointer; }

.twentytwenty-horizontal .twentytwenty-handle:before {
  bottom: 50%;
  margin-bottom: 22px;
  -webkit-box-shadow: 0 3px 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5);
  -moz-box-shadow: 0 3px 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5);
  box-shadow: 0 3px 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5); }
.twentytwenty-horizontal .twentytwenty-handle:after {
  top: 50%;
  margin-top: 22px;
  -webkit-box-shadow: 0 -3px 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5);
  -moz-box-shadow: 0 -3px 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5);
  box-shadow: 0 -3px 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5); }

.twentytwenty-vertical .twentytwenty-handle:before {
  left: 50%;
  margin-left: 22px;
  -webkit-box-shadow: 3px 0 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5);
  -moz-box-shadow: 3px 0 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5);
  box-shadow: 3px 0 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5); }
.twentytwenty-vertical .twentytwenty-handle:after {
  right: 50%;
  margin-right: 22px;
  -webkit-box-shadow: -3px 0 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5);
  -moz-box-shadow: -3px 0 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5);
  box-shadow: -3px 0 0 white, 0px 0px 12px rgba(51, 51, 51, 0.5); }

.twentytwenty-left-arrow {
  border-right: 6px solid white;
  left: 50%;
  margin-left: -17px; }

.twentytwenty-right-arrow {
  border-left: 6px solid white;
  right: 50%;
  margin-right: -17px; }

.twentytwenty-up-arrow {
  border-bottom: 6px solid white;
  top: 50%;
  margin-top: -17px; }

.twentytwenty-down-arrow {
  border-top: 6px solid white;
  bottom: 50%;
  margin-bottom: -17px; }

/* bar 컬러 */
.twentytwenty-horizontal .twentytwenty-handle:before,
.twentytwenty-horizontal .twentytwenty-handle:after {box-shadow: none;}

.twentytwenty-handle {z-index: 999999; border-color: #fff; background-color: #fff; box-shadow: none;}

/* 가운데 동그라미 부분 */
.twentytwenty-left-arrow {border-right-color: var(--bar-arrow-color) !important;}
.twentytwenty-right-arrow {border-left-color: var(--bar-arrow-color) !important;}

/* swiper css */
.swiper-bg{padding-bottom: 8em; background-color: #ffe5f4; overflow: hidden;}
.swiper-container {width: 93%; border-radius: 2em; position: relative;}
.swiper-container .swiper-wrapper {padding-bottom: 6em; border-radius: 2em;}
.swiper-container img {margin: 0 auto; width: 100%; border-radius: 2em;}
.swiper-container-horizontal>.swiper-pagination-bullets .swiper-pagination-bullet {margin:0 0.5em !important;}
.swiper-container-horizontal>.swiper-pagination-bullets,.swiper-pagination-custom,.swiper-pagination-fraction {bottom: 2.5em !important;}
.swiper-pagination-bullet {width: 1.1em !important; height: 1.1em !important; opacity: 1 !important; background:#fff !important;}
.swiper-pagination-bullet-active {background:#ff58b6 !important;}

.form {background-color: #8f3869;}
.form .formContents {padding: 7em 4em;}

/* input_box */
.form .input_box {display: grid; gap: 1em;}
.form .input_box .input_row {display: grid; grid-template-columns: 18.4em 1fr; gap: 0.1em; border-radius: var(--common-border-radius); background-color: #fff;}
.form .input_box .input_row .input_info {padding: 0.8em 1em; position: relative; display: flex; gap: 0.3em; align-items: center; font-size: 3.1em; font-weight: 700; color: #000;}
.form .input_box .input_row .input_info .asterisk {color: #ff58b6;}
.form .input_box .input_row .inp {font-size: 3.3em;}
.form .input_box .input_row .inp::placeholder {color: #ccc;}

.form .description.top {margin-bottom: 2.5em; padding: 2.3em 0; width: 100%; line-height: 1.3; border-radius: var(--common-border-radius); color: #bca0b0; background-color: #812a5b;}
.form .description.top .ad_txt {padding: 0; font-size: 1.6em;}
.form .agBox {margin: 1.4em auto; width: 100%; font-size: 1.7em; color: #fff;}
.form .agreement {font-size: 1.9em;}

/* submit CSS */
.form .submit {margin: 0; padding: 0; display: grid; gap: 1em;}
.form .submit input[type="submit"] {margin: 0 auto; padding: 0.55em 0; width: 67%; font-size: 5.2em; font-weight: 600; border: none; border-radius: 9999px; cursor: pointer; color: #fff; background-color: #000;}

.form input[type="checkbox"] + span:before {border-color: #fff;}

#vimeoWrap{position: relative; padding: 21em; height: 0; overflow: hidden; margin: 0; background: linear-gradient(to bottom, #fff 70%, #fa7ac2 30%);}
.video_view {}
#player {border-radius: 2em !important; border: 0.2em solid #8f3869 !important;}
#vimeoWrap iframe, #vimeoWrap object, #vimeoWrap embed {position: absolute; top: 0; left: 0; width: 100%; height: 100%;}

/* FOOTER CSS */
.footer {padding: 4em 5.5em; background-color: #e9e9e9;}
.footer .footer-title {font-size: 3em; font-weight: 700;}
.footer .notice-list {margin-top: 1em; display: grid; gap: 0.9em; list-style-position: inside; list-style-type: '* ';}
.footer .notice-list .notice-item {list-style-position: inherit; list-style-type: inherit; line-height: 1.3; font-size: 2em; color: #3C4141;}
.footer .notice-list .notice-item.c-red {color: #f00;}
.footer .address {margin-top: 3em; text-align: center; padding: 2em 1em; border-radius: 1em; background-color: #3D3D3D;}
.footer .address .address-text {line-height: 1.3; font-size: 2em; color: #fff;}
.footer .address .copyright {margin-top: 0.5em; font-size: 1.6em; font-weight: 100; color: #fff;}

@media screen and (max-width: 768px) {
    body {font-size: 1.25vw;}
}
</style>
<!-- swiper -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css"/>
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- swiper end -->
<div id="wrap">
<div class="container">
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_00.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
    <div class="twentytwenty-bg">
        <div class="twentytwenty-wrapper">
            <div class="twentytwenty-wrapper twentytwenty-horizontal">
                <div class="twentytwenty-container" style="height: 493.344px;">
                    <img src="//static.resta.co.kr/event/v_${eventSeq}/before_01.png" class="twentytwenty-before" style="clip: rect(0px, 373px, 493.344px, 0px);">
                    <img src="//static.resta.co.kr/event/v_${eventSeq}/after_01.png" class="twentytwenty-after" style="clip: rect(0px, 746px, 493.344px, 373px);">
                    <div class="twentytwenty-overlay">
                        <div class="twentytwenty-before-label" data-content="Before"></div>
                        <div class="twentytwenty-after-label" data-content="After"></div>
                    </div>
                    <div class="twentytwenty-handle">
                        <span class="twentytwenty-left-arrow"></span>
                        <span class="twentytwenty-right-arrow"></span>
                    </div>
                </div>
            </div>
            <script>$(window).on('load', function () { $(".twentytwenty-container").twentytwenty(); });</script>
        </div>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
</div>

<div class="form">
    <form id="form-1" method="POST" accept-charset="utf-8"> 

        <div class="formContents">
            <div class="description top">
                <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
            </div>

            <div class="input_box">
                <label class="input_row">
                    <div class="input_info"><span>이름</span><span class="asterisk">*</span></div>
                    <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" maxlength="8" placeholder="이름 입력">
                </label>

                <label class="input_row">
                    <div class="input_info"><span>나이</span><span class="asterisk">*</span></div>
                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이 입력" data-min="20" data-max="99">
                </label>

                <label class="input_row">
                    <div class="input_info"><span>연락처</span><span class="asterisk">*</span></div>
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="'-'없이 입력">
                </label>
            </div>
            
            <div class="agBox">
                <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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
                    <li>개인정보 취급 위탁을 받는자 : (주)리스타, (주)테크랩스, (주)메타케어</li>
                    <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                    <br>
                    <li>개인정보 취급 위탁을 받는자 : (주)리팅랩스, (주)리팅부산, 리팅성형외과의원 서울점, 리팅성형외과의원 부산점</li>
                    <li>개인정보 취급 위탁을 하는 업무의 내용 : 이벤트, 전산관리 위탁</li>
                    <br>
                    <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                </ol>
            </div>
            <div class="submit"><input type="submit" onclick="fnForm('form-1')" value="상담 신청하기"></div>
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
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.gif"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_07.jpg"></div>
    <div class="swiper-bg">
        <div class="swiper-container">
            <div class="swiper-wrapper">
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
            </div>
            <div class="swiper-pagination"></div>
        </div>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_08.jpg"></div>
    <div id="vimeoWrap">
        <div class="video_view">
            <iframe src="https://player.vimeo.com/video/865460608?h=9da2b05031&amp;muted=1&amp;autoplay=1&amp;loop=1" width="680" height="382" frameborder="0" allow="autoplay; fullscreen; picture-in-picture" allowfullscreen=""></iframe>
        </div>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_09.jpg"></div>
    <div class="footer">
        <div class="footer-title">유의사항</div>
        <div class="notice-list">
            <li class="notice-item">이벤트 기간 : 2025-07-01 ~ 2025-07-31</li>
            <li class="notice-item">대상 : ${resVo.target}</li>
            <li class="notice-item">모든 시술 및 수술은 상담 후, 개인의 상태에 따라 그 방법과 비용이 달라질 수 있습니다.</li>
            <li class="notice-item">모든 시술 및 수술은 개인에 따라 출혈, 부종, 멍 등의 부작용이 발생할 수 있으니 주의가 필요합니다. 이는 의료진과의 상담을 통해 문제점을 예방하고 최소화 할 수 있습니다.</li>
            <li class="notice-item">모든 시술 및 수술은 개인에 따라 그 효과의 차이가 있을 수 있습니다.</li>
            <li class="notice-item">기저 질환 및 복용약에 따라 주치의의 소견서가 필요할 수 있으며, 시술 및 수술이 어려울 수 있습니다.</li>
            <li class="notice-item c-red"><span>항암 치료를 진행 중이신 고객님은 리프팅 시/수술이 상담이 어렵습니다.</span></li>
        </div>
        <div class="address">
            <p class="address-text">
                리팅성형외과의원 | 대표 : 이성준 | 사업자등록번호 207-11-91224<br>
                서울 강남구 도산대로 119 K타워 7층 | 대표번호 : 1899-9717
            </p>
            <div class="copyright">COPYRIGHT ⓒ LITING.CO.KR ALL RIGHT RESERVED</div>
        </div>
    </div>
</div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    var mySwiper = new Swiper('.swiper-container', {
        autoHeight: true,
        loop: true, // 슬라이드 반복
        autoplay: { // 자동 재생
            delay: 500, // 딜레이 0
        },
        speed: 3000, // 슬라이드 속도 2초
        navigation: { // 네비게이션 설정
            nextEl: '.swiper-button-next', // 다음 버튼 클래스명
            prevEl: '.swiper-button-prev', // 이번 버튼 클래스명
        },
        pagination: {
            el: '.swiper-pagination',
            clickable: true,
        },
    });

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// let selectedRadio1 = procForm.querySelector(`input[name="tage"]:checked`);
		// if (!selectedRadio1) {
		// 	alert("연령대를 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='age']").value = selectedRadio1.value;
		// }
		
		// let selectedRadio2 = procForm.querySelector(`input[name="tadd1"]:checked`);
		// if (!selectedRadio2) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add1']").value = selectedRadio2.value;
		// }
		
		/*
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`).value;
		procForm.querySelector("input[name='add2']").value = selectedRadio2;
		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
		procForm.querySelector("input[name='add3']").value = selectedRadio3;
		*/
		
		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			// ,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForms(procForm, required);
	}

</script> 

<script>
  //twentytwenty
    (function($){
      $.fn.twentytwenty = function(options) {
        var options = $.extend({
          default_offset_pct: 0.5,
          orientation: 'horizontal',
          before_label: 'Before',
          after_label: 'After',
          no_overlay: false,
          move_slider_on_hover: false,
          move_with_handle_only: true,
          click_to_move: false
        }, options);

        return this.each(function() {

          var sliderPct = options.default_offset_pct;
          var container = $(this);
          var sliderOrientation = options.orientation;
          var beforeDirection = (sliderOrientation === 'vertical') ? 'down' : 'left';
          var afterDirection = (sliderOrientation === 'vertical') ? 'up' : 'right';


          container.wrap("<div class='twentytwenty-wrapper twentytwenty-" + sliderOrientation + "'></div>");
          if(!options.no_overlay) {
            container.append("<div class='twentytwenty-overlay'></div>");
            var overlay = container.find(".twentytwenty-overlay");
            overlay.append("<div class='twentytwenty-before-label' data-content='"+options.before_label+"'></div>");
            overlay.append("<div class='twentytwenty-after-label' data-content='"+options.after_label+"'></div>");
          }
          var beforeImg = container.find("img:first");
          var afterImg = container.find("img:last");
          container.append("<div class='twentytwenty-handle'></div>");
          var slider = container.find(".twentytwenty-handle");
          slider.append("<span class='twentytwenty-" + beforeDirection + "-arrow'></span>");
          slider.append("<span class='twentytwenty-" + afterDirection + "-arrow'></span>");
          container.addClass("twentytwenty-container");
          beforeImg.addClass("twentytwenty-before");
          afterImg.addClass("twentytwenty-after");
          
          var calcOffset = function(dimensionPct) {
            var w = beforeImg.width();
            var h = beforeImg.height();
            return {
              w: w+"px",
              h: h+"px",
              cw: (dimensionPct*w)+"px",
              ch: (dimensionPct*h)+"px"
            };
          };

          var adjustContainer = function(offset) {
            if (sliderOrientation === 'vertical') {
              beforeImg.css("clip", "rect(0,"+offset.w+","+offset.ch+",0)");
              afterImg.css("clip", "rect("+offset.ch+","+offset.w+","+offset.h+",0)");
            }
            else {
              beforeImg.css("clip", "rect(0,"+offset.cw+","+offset.h+",0)");
              afterImg.css("clip", "rect(0,"+offset.w+","+offset.h+","+offset.cw+")");
          }
            container.css("height", offset.h);
          };

          var adjustSlider = function(pct) {
            var offset = calcOffset(pct);
            slider.css((sliderOrientation==="vertical") ? "top" : "left", (sliderOrientation==="vertical") ? offset.ch : offset.cw);
            adjustContainer(offset);
          };

          // Return the number specified or the min/max number if it outside the range given.
          var minMaxNumber = function(num, min, max) {
            return Math.max(min, Math.min(max, num));
          };

          // Calculate the slider percentage based on the position.
          var getSliderPercentage = function(positionX, positionY) {
            var sliderPercentage = (sliderOrientation === 'vertical') ?
              (positionY-offsetY)/imgHeight :
              (positionX-offsetX)/imgWidth;

            return minMaxNumber(sliderPercentage, 0, 1);
          };


          $(window).on("resize.twentytwenty", function(e) {
            adjustSlider(sliderPct);
          });

          var offsetX = 0;
          var offsetY = 0;
          var imgWidth = 0;
          var imgHeight = 0;
          var onMoveStart = function(e) {
            if (((e.distX > e.distY && e.distX < -e.distY) || (e.distX < e.distY && e.distX > -e.distY)) && sliderOrientation !== 'vertical') {
              e.preventDefault();
            }
            else if (((e.distX < e.distY && e.distX < -e.distY) || (e.distX > e.distY && e.distX > -e.distY)) && sliderOrientation === 'vertical') {
              e.preventDefault();
            }
            container.addClass("active");
            offsetX = container.offset().left;
            offsetY = container.offset().top;
            imgWidth = beforeImg.width(); 
            imgHeight = beforeImg.height();          
          };
          var onMove = function(e) {
            if (container.hasClass("active")) {
              sliderPct = getSliderPercentage(e.pageX, e.pageY);
              adjustSlider(sliderPct);
            }
          };
          var onMoveEnd = function() {
              container.removeClass("active");
          };

          var moveTarget = options.move_with_handle_only ? slider : container;
          moveTarget.on("movestart",onMoveStart);
          moveTarget.on("move",onMove);
          moveTarget.on("moveend",onMoveEnd);

          if (options.move_slider_on_hover) {
            container.on("mouseenter", onMoveStart);
            container.on("mousemove", onMove);
            container.on("mouseleave", onMoveEnd);
          }

          slider.on("touchmove", function(e) {
            e.preventDefault();
          });

          container.find("img").on("mousedown", function(event) {
            event.preventDefault();
          });

          if (options.click_to_move) {
            container.on('click', function(e) {
              offsetX = container.offset().left;
              offsetY = container.offset().top;
              imgWidth = beforeImg.width();
              imgHeight = beforeImg.height();

              sliderPct = getSliderPercentage(e.pageX, e.pageY);
              adjustSlider(sliderPct);
            });
          }

          $(window).trigger("resize.twentytwenty");
        });
      };

    })(jQuery);
</script>
<script>
  // DOM.event.move
(function(fn) {
	if (typeof define === 'function' && define.amd) {
        define([], fn);
    } else if ((typeof module !== "undefined" && module !== null) && module.exports) {
        module.exports = fn;
	} else {
		fn();
	}
})(function(){
	var assign = Object.assign || window.jQuery && jQuery.extend;

	// Number of pixels a pressed pointer travels before movestart
	// event is fired.
	var threshold = 8;

	// Shim for requestAnimationFrame, falling back to timer. See:
	// see http://paulirish.com/2011/requestanimationframe-for-smart-animating/
	var requestFrame = (function(){
		return (
			window.requestAnimationFrame ||
			window.webkitRequestAnimationFrame ||
			window.mozRequestAnimationFrame ||
			window.oRequestAnimationFrame ||
			window.msRequestAnimationFrame ||
			function(fn, element){
				return window.setTimeout(function(){
					fn();
				}, 25);
			}
		);
	})();
	
	// Shim for customEvent
	// see https://developer.mozilla.org/en-US/docs/Web/API/CustomEvent/CustomEvent#Polyfill
	(function () {
		if ( typeof window.CustomEvent === "function" ) return false;
		function CustomEvent ( event, params ) {
			params = params || { bubbles: false, cancelable: false, detail: undefined };
			var evt = document.createEvent( 'CustomEvent' );
			evt.initCustomEvent( event, params.bubbles, params.cancelable, params.detail );
			return evt;
		}
		
		CustomEvent.prototype = window.Event.prototype;
		window.CustomEvent = CustomEvent;
	})();

	var ignoreTags = {
			textarea: true,
			input: true,
			select: true,
			button: true
		};

	var mouseevents = {
		move:   'mousemove',
		cancel: 'mouseup dragstart',
		end:    'mouseup'
	};

	var touchevents = {
		move:   'touchmove',
		cancel: 'touchend',
		end:    'touchend'
	};

	var rspaces = /\s+/;


	// DOM Events

	var eventOptions = { bubbles: true, cancelable: true };

	var eventsSymbol = typeof Symbol === "function" ? Symbol('events') : {};

	function createEvent(type) {
		return new CustomEvent(type, eventOptions);
	}

	function getEvents(node) {
		return node[eventsSymbol] || (node[eventsSymbol] = {});
	}

	function on(node, types, fn, data, selector) {
		types = types.split(rspaces);

		var events = getEvents(node);
		var i = types.length;
		var handlers, type;

		function handler(e) { fn(e, data); }

		while (i--) {
			type = types[i];
			handlers = events[type] || (events[type] = []);
			handlers.push([fn, handler]);
			node.addEventListener(type, handler);
		}
	}

	function off(node, types, fn, selector) {
		types = types.split(rspaces);

		var events = getEvents(node);
		var i = types.length;
		var type, handlers, k;

		if (!events) { return; }

		while (i--) {
			type = types[i];
			handlers = events[type];
			if (!handlers) { continue; }
			k = handlers.length;
			while (k--) {
				if (handlers[k][0] === fn) {
					node.removeEventListener(type, handlers[k][1]);
					handlers.splice(k, 1);
				}
			}
		}
	}

	function trigger(node, type, properties) {
		// Don't cache events. It prevents you from triggering an event of a
		// given type from inside the handler of another event of that type.
		var event = createEvent(type);
		if (properties) { assign(event, properties); }
		node.dispatchEvent(event);
	}


	// Constructors

	function Timer(fn){
		var callback = fn,
		    active = false,
		    running = false;

		function trigger(time) {
			if (active){
				callback();
				requestFrame(trigger);
				running = true;
				active = false;
			}
			else {
				running = false;
			}
		}

		this.kick = function(fn) {
			active = true;
			if (!running) { trigger(); }
		};

		this.end = function(fn) {
			var cb = callback;

			if (!fn) { return; }

			// If the timer is not running, simply call the end callback.
			if (!running) {
				fn();
			}
			// If the timer is running, and has been kicked lately, then
			// queue up the current callback and the end callback, otherwise
			// just the end callback.
			else {
				callback = active ?
					function(){ cb(); fn(); } :
					fn ;

				active = true;
			}
		};
	}


	// Functions

	function noop() {}

	function preventDefault(e) {
		e.preventDefault();
	}

	function isIgnoreTag(e) {
		return !!ignoreTags[e.target.tagName.toLowerCase()];
	}

	function isPrimaryButton(e) {
		// Ignore mousedowns on any button other than the left (or primary)
		// mouse button, or when a modifier key is pressed.
		return (e.which === 1 && !e.ctrlKey && !e.altKey);
	}

	function identifiedTouch(touchList, id) {
		var i, l;

		if (touchList.identifiedTouch) {
			return touchList.identifiedTouch(id);
		}

		// touchList.identifiedTouch() does not exist in
		// webkit yet�� we must do the search ourselves...

		i = -1;
		l = touchList.length;

		while (++i < l) {
			if (touchList[i].identifier === id) {
				return touchList[i];
			}
		}
	}

	function changedTouch(e, data) {
		var touch = identifiedTouch(e.changedTouches, data.identifier);

		// This isn't the touch you're looking for.
		if (!touch) { return; }

		// Chrome Android (at least) includes touches that have not
		// changed in e.changedTouches. That's a bit annoying. Check
		// that this touch has changed.
		if (touch.pageX === data.pageX && touch.pageY === data.pageY) { return; }

		return touch;
	}


	// Handlers that decide when the first movestart is triggered

	function mousedown(e){
		// Ignore non-primary buttons
		if (!isPrimaryButton(e)) { return; }

		// Ignore form and interactive elements
		if (isIgnoreTag(e)) { return; }

		on(document, mouseevents.move, mousemove, e);
		on(document, mouseevents.cancel, mouseend, e);
	}

	function mousemove(e, data){
		checkThreshold(e, data, e, removeMouse);
	}

	function mouseend(e, data) {
		removeMouse();
	}

	function removeMouse() {
		off(document, mouseevents.move, mousemove);
		off(document, mouseevents.cancel, mouseend);
	}

	function touchstart(e) {
		// Don't get in the way of interaction with form elements
		if (ignoreTags[e.target.tagName.toLowerCase()]) { return; }

		var touch = e.changedTouches[0];

		// iOS live updates the touch objects whereas Android gives us copies.
		// That means we can't trust the touchstart object to stay the same,
		// so we must copy the data. This object acts as a template for
		// movestart, move and moveend event objects.
		var data = {
			target:     touch.target,
			pageX:      touch.pageX,
			pageY:      touch.pageY,
			identifier: touch.identifier,

			// The only way to make handlers individually unbindable is by
			// making them unique.
			touchmove:  function(e, data) { touchmove(e, data); },
			touchend:   function(e, data) { touchend(e, data); }
		};

		on(document, touchevents.move, data.touchmove, data);
		on(document, touchevents.cancel, data.touchend, data);
	}

	function touchmove(e, data) {
		var touch = changedTouch(e, data);
		if (!touch) { return; }
		checkThreshold(e, data, touch, removeTouch);
	}

	function touchend(e, data) {
		var touch = identifiedTouch(e.changedTouches, data.identifier);
		if (!touch) { return; }
		removeTouch(data);
	}

	function removeTouch(data) {
		off(document, touchevents.move, data.touchmove);
		off(document, touchevents.cancel, data.touchend);
	}

	function checkThreshold(e, data, touch, fn) {
		var distX = touch.pageX - data.pageX;
		var distY = touch.pageY - data.pageY;

		// Do nothing if the threshold has not been crossed.
		if ((distX * distX) + (distY * distY) < (threshold * threshold)) { return; }

		triggerStart(e, data, touch, distX, distY, fn);
	}

	function triggerStart(e, data, touch, distX, distY, fn) {
		var touches = e.targetTouches;
		var time = e.timeStamp - data.timeStamp;

		// Create a movestart object with some special properties that
		// are passed only to the movestart handlers.
		var template = {
			altKey:     e.altKey,
			ctrlKey:    e.ctrlKey,
			shiftKey:   e.shiftKey,
			startX:     data.pageX,
			startY:     data.pageY,
			distX:      distX,
			distY:      distY,
			deltaX:     distX,
			deltaY:     distY,
			pageX:      touch.pageX,
			pageY:      touch.pageY,
			velocityX:  distX / time,
			velocityY:  distY / time,
			identifier: data.identifier,
			targetTouches: touches,
			finger: touches ? touches.length : 1,
			enableMove: function() {
				this.moveEnabled = true;
				this.enableMove = noop;
				e.preventDefault();
			}
		};

		// Trigger the movestart event.
		trigger(data.target, 'movestart', template);

		// Unbind handlers that tracked the touch or mouse up till now.
		fn(data);
	}


	// Handlers that control what happens following a movestart

	function activeMousemove(e, data) {
		var timer  = data.timer;

		data.touch = e;
		data.timeStamp = e.timeStamp;
		timer.kick();
	}

	function activeMouseend(e, data) {
		var target = data.target;
		var event  = data.event;
		var timer  = data.timer;

		removeActiveMouse();

		endEvent(target, event, timer, function() {
			// Unbind the click suppressor, waiting until after mouseup
			// has been handled.
			setTimeout(function(){
				off(target, 'click', preventDefault);
			}, 0);
		});
	}

	function removeActiveMouse() {
		off(document, mouseevents.move, activeMousemove);
		off(document, mouseevents.end, activeMouseend);
	}

	function activeTouchmove(e, data) {
		var event = data.event;
		var timer = data.timer;
		var touch = changedTouch(e, event);

		if (!touch) { return; }

		// Stop the interface from gesturing
		e.preventDefault();

		event.targetTouches = e.targetTouches;
		data.touch = touch;
		data.timeStamp = e.timeStamp;

		timer.kick();
	}

	function activeTouchend(e, data) {
		var target = data.target;
		var event  = data.event;
		var timer  = data.timer;
		var touch  = identifiedTouch(e.changedTouches, event.identifier);

		// This isn't the touch you're looking for.
		if (!touch) { return; }

		removeActiveTouch(data);
		endEvent(target, event, timer);
	}

	function removeActiveTouch(data) {
		off(document, touchevents.move, data.activeTouchmove);
		off(document, touchevents.end, data.activeTouchend);
	}


	// Logic for triggering move and moveend events

	function updateEvent(event, touch, timeStamp) {
		var time = timeStamp - event.timeStamp;

		event.distX =  touch.pageX - event.startX;
		event.distY =  touch.pageY - event.startY;
		event.deltaX = touch.pageX - event.pageX;
		event.deltaY = touch.pageY - event.pageY;

		// Average the velocity of the last few events using a decay
		// curve to even out spurious jumps in values.
		event.velocityX = 0.3 * event.velocityX + 0.7 * event.deltaX / time;
		event.velocityY = 0.3 * event.velocityY + 0.7 * event.deltaY / time;
		event.pageX =  touch.pageX;
		event.pageY =  touch.pageY;
	}

	function endEvent(target, event, timer, fn) {
		timer.end(function(){
			trigger(target, 'moveend', event);
			return fn && fn();
		});
	}


	// Set up the DOM

	function movestart(e) {
		if (e.defaultPrevented) { return; }
		if (!e.moveEnabled) { return; }

		var event = {
			startX:        e.startX,
			startY:        e.startY,
			pageX:         e.pageX,
			pageY:         e.pageY,
			distX:         e.distX,
			distY:         e.distY,
			deltaX:        e.deltaX,
			deltaY:        e.deltaY,
			velocityX:     e.velocityX,
			velocityY:     e.velocityY,
			identifier:    e.identifier,
			targetTouches: e.targetTouches,
			finger:        e.finger
		};

		var data = {
			target:    e.target,
			event:     event,
			timer:     new Timer(update),
			touch:     undefined,
			timeStamp: e.timeStamp
		};

		function update(time) {
			updateEvent(event, data.touch, data.timeStamp);
			trigger(data.target, 'move', event);
		}

		if (e.identifier === undefined) {
			// We're dealing with a mouse event.
			// Stop clicks from propagating during a move
			on(e.target, 'click', preventDefault);
			on(document, mouseevents.move, activeMousemove, data);
			on(document, mouseevents.end, activeMouseend, data);
		}
		else {
			// In order to unbind correct handlers they have to be unique
			data.activeTouchmove = function(e, data) { activeTouchmove(e, data); };
			data.activeTouchend = function(e, data) { activeTouchend(e, data); };

			// We're dealing with a touch.
			on(document, touchevents.move, data.activeTouchmove, data);
			on(document, touchevents.end, data.activeTouchend, data);
		}
	}

	on(document, 'mousedown', mousedown);
	on(document, 'touchstart', touchstart);
	on(document, 'movestart', movestart);


	// jQuery special events
	//
	// jQuery event objects are copies of DOM event objects. They need
	// a little help copying the move properties across.

	if (!window.jQuery) { return; }

	var properties = ("startX startY pageX pageY distX distY deltaX deltaY velocityX velocityY").split(' ');

	function enableMove1(e) { e.enableMove(); }
	function enableMove2(e) { e.enableMove(); }
	function enableMove3(e) { e.enableMove(); }

	function add(handleObj) {
		var handler = handleObj.handler;

		handleObj.handler = function(e) {
			// Copy move properties across from originalEvent
			var i = properties.length;
			var property;

			while(i--) {
				property = properties[i];
				e[property] = e.originalEvent[property];
			}

			handler.apply(this, arguments);
		};
	}

	jQuery.event.special.movestart = {
		setup: function() {
			// Movestart must be enabled to allow other move events
			on(this, 'movestart', enableMove1);

			// Do listen to DOM events
			return false;
		},

		teardown: function() {
			off(this, 'movestart', enableMove1);
			return false;
		},

		add: add
	};

	jQuery.event.special.move = {
		setup: function() {
			on(this, 'movestart', enableMove2);
			return false;
		},

		teardown: function() {
			off(this, 'movestart', enableMove2);
			return false;
		},

		add: add
	};

	jQuery.event.special.moveend = {
		setup: function() {
			on(this, 'movestart', enableMove3);
			return false;
		},

		teardown: function() {
			off(this, 'movestart', enableMove3);
			return false;
		},

		add: add
	};
});
</script>