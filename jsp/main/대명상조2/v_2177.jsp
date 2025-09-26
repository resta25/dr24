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
* {box-sizing: border-box;}
#wrap {font-family: 'Pretendard'; background: #f7f5fa;}
.form {background: #e2d3f3;}
#form-2 {background: #decdf1;}
.legend {width: 30%; font-size: 120%; font-weight: 700; flex-shrink: 0;}

/* 하단 db영역 */
.form_inner {margin: 0 auto; background: #1d1139; padding: 2em; border-top-left-radius: 2em; border-top-right-radius: 2em;}
.notice {color: #fff; padding-bottom: 3%;}
.notice p {padding: 0; margin: 0; text-align: center;}
.notice p:nth-of-type(1) {font-size: 170%; }
.notice p:nth-of-type(2) {font-size: 130%;}
.db-box {display: flex; gap: 1%;}
.db-box .formGroup {display: flex; flex-direction: column; width: 50%; gap: 4%;}
.formGroup .user_info {display: flex; align-items: center; background: #fff; border-radius: 0.5em; padding: 0.9em; height: 4rem;  padding-right: 0;}
.formGroup .user_info input {font-size: 120%;}

.db-box .select-box {display: flex; flex-direction: column;width: 50%; gap: 4%;}
.select-box .question_box {background: #fff; border-radius: 0.5em; padding: 1em; padding-right: 0; display: flex; align-items: center; height: 100%;}
/* .select-box .question_box:nth-of-type(1) {margin-bottom: 1%;} */
.select-box .question_box .q_select {border: none; font-size: 130%; width: 100%; background: none !important;}
.select-box .question_box .q_select option {width: 100%;}

.form .agBox {color: #fff; padding: 2% 0; margin: 0; width: 100%; text-align: left; margin-top: 2%;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}

.description {background-color: #decdf1; font-size: 80%;}
.description p {padding: 0; margin: 0;}

.form .submit {width: 100%;}
.form .submit input[type="image"] {width: 100%;}

.description {padding: 2rem 0;}
.description p,
.description span,
.description .ad_txt {font-size: 100%; font-weight: normal; text-align: center; display: block;}
#event-period {font-weight: 700;}

/* 슬라이드 영역 */
.slide-box {background: #a238dd; padding-top: 1rem;}
.slide2 {background: #decdf1;}
.mySwiper { width: 95%;}
.swiper-slide img {width: 100%;}


/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 95%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (min-width: 1921px) {
}
@media screen and (max-width: 768px) {
	/* #wrap {padding-bottom: 20em;} */
	.legend {width: 12vw;}
	.db-box .select-box,
	.db-box .formGroup {width: 100%;}
}
@media screen and (max-width: 630px) {
}
@media screen and (max-width: 480px){
	.form_inner {}
	.db-box {flex-direction: column;}
	.db-box .formGroup {flex-direction: row; gap: 2%; margin-bottom: 2%;}
	.db-box .select-box {flex-direction: row; gap: 2%;}
	.legend  {width: 35%; font-size: 100%;}
	.formGroup .user_info {height: 3rem;}
	.formGroup .user_info input {font-size: 100%;}
	.select-box .question_box .q_select {font-size: 100%;}
	.select-box .question_box:nth-of-type(1) {margin-bottom: 0;}
}

@media screen and (max-width: 430px){
}

@media screen and (max-width: 395px){

}
</style>
<!-- sipwer -->
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<!-- sipwer end -->
<div class="overlay"></div>
<div class="agreeModalBox">
	<div class="closeBtn">X</div>          
	<div class="newAgreement">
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
</div>
<div id="wrap"> 
    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
		<!-- <div class="description">
			<div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
			<p id="event-period"></p>
			<span>대상 : ${resVo.target}</span>
		</div> -->
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
			<div class="form_inner">
				<div class="notice">
					<p><b>신청불가 조건</b></p>
					<p>신용불량자 | 외국인 | 27세 미만 65세 이상</p>
				</div>
				<div class="db-box">
					<div class="formGroup">
						<div class="user_info user_name">
							<span class="legend">이&nbsp;&nbsp;&nbsp;름 |</span>
							<input type="text" name="name" id="name" class="inp" required  autocomplete="off" >
						</div>
						<div class="user_info user_phone">
							<span class="legend">연락처 |</span>
							<input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11">
						</div>
					</div>
		
					<div class="select-box">
						<div class="question_box">
							<select class="q_select" name="tadd1" required>
								<option value="" disabled selected>희망가전1</option>
								<option value="[애플]맥북 PRO 14">[애플]맥북 PRO 14</option>
								<option value="[애플]맥북 에어 15 노트북">[애플]맥북 에어 15 노트북</option>
								<option value="[애플]아이패드 에어11">[애플]아이패드 에어11</option>
								<option value="[LG] 86인치 UHD TV+27인치 스탠바이미">[LG] 86인치 UHD TV+27인치 스탠바이미</option>
								<option value="[LG] 65인치 OLED  TV+공기청정기">[LG] 65인치 OLED  TV+공기청정기</option>
								<option value="[LG] 75인치 QNED TV+ 제습기">[LG] 75인치 QNED TV+ 제습기</option>
								<option value="[LG] 오브제 안마의자 + 스텐바이미">[LG] 오브제 안마의자 + 스텐바이미</option>
								<option value="[LG] 시네빔+엑스붐 SET">[LG] 시네빔+엑스붐 SET</option>
								<option value="[LG] 오브제  스타일러+오브제 A9 청소기">[LG] 오브제  스타일러+오브제 A9 청소기</option>
								<option value="[LG]그램(17인치/15인치)노트북">[LG]그램(17인치/15인치)노트북</option>
								<option value="[LG] 퓨리케어 오브제 컬렉션 얼음정수기">[LG] 퓨리케어 오브제 컬렉션 얼음정수기</option>
								<option value="[LG]27인치 스탠바이미/ 스텐바이미GO">[LG]27인치 스탠바이미/ 스텐바이미GO</option>
								<option value="[LG] 식기 세척기">[LG] 식기 세척기</option>
								<option value="[MSI]게이밍노트북SET">[MSI]게이밍노트북SET</option>
								<option value="[삼성]갤럭시북4 Pro360 16인치(남은수량: 1개)">[삼성]갤럭시북4 Pro360 16인치(남은수량: 1개)</option>
								<option value="[삼성]갤럭시북4 울트라 16인치">[삼성]갤럭시북4 울트라 16인치</option>
								<option value="[삼성] 85인치 QLED TV+사운드바SET">[삼성] 85인치 QLED TV+사운드바SET</option>
								<option value="[삼성] 75인치 QLED TV+43인치 세리프TV">[삼성] 75인치 QLED TV+43인치 세리프TV</option>
								<option value="[삼성] 85인치 QLED TV+ 갤럭시 탭 A9">[삼성] 85인치 QLED TV+ 갤럭시 탭 A9</option>
								<option value="[삼성] 비스포크 패밀리 허브 냉장고">[삼성] 비스포크 패밀리 허브 냉장고</option>
								<option value="[삼성] 더프리미어 빔프로젝터">[삼성] 더프리미어 빔프로젝터</option>
								<option value="[삼성] 비스포크 AI 스팀 로봇 청소기">[삼성] 비스포크 AI 스팀 로봇 청소기</option>
								<option value="[삼성] 비스포크 슈드레서">[삼성] 비스포크 슈드레서</option>
								<option value="[삼성]더세리프TV+빔프로젝터SET">[삼성]더세리프TV+빔프로젝터SET</option>
								<option value="[삼성/LG]최신냉장고">[삼성/LG]최신냉장고</option>
								<option value="[삼성/LG]김치냉장고">[삼성/LG]김치냉장고</option>
								<option value="[삼성/LG]세탁기+건조기SET">[삼성/LG]세탁기+건조기SET</option>
								<option value="[삼성/LG]UHD+QLED TV 86~55">[삼성/LG]UHD+QLED TV 86~55</option>
								<option value="[삼성/LG]에어드레서/스타일러">[삼성/LG]에어드레서/스타일러</option>
								<option value="[삼성/LG]스탠드 에어컨">[삼성/LG]스탠드 에어컨</option>
								<option value="[삼성/LG]2in1에어컨(벽걸이포함)">[삼성/LG]2in1에어컨(벽걸이포함)</option>
								<option value="[다이슨] 플로어스탠드/모프스탠드">[다이슨] 플로어스탠드/모프스탠드</option>
								<option value="[다이슨/삼성/LG]청소기">[다이슨/삼성/LG]청소기</option>
								<option value="[다이슨/삼성/LG]공기청정기">[다이슨/삼성/LG]공기청정기</option>
								<option value="[다이슨]에어랩+드라이기">[다이슨]에어랩+드라이기</option>
								<option value="[바디프렌드/코지마/세라젬]안마의자">[바디프렌드/코지마/세라젬]안마의자</option>
								<option value="[아츠아크] 소파SET">[아츠아크] 소파SET</option>
								<option value="[세라젬] 파우제 M2+M4">[세라젬] 파우제 M2+M4</option>
								<option value="[세라젬] 더 뉴 마스터 V4">[세라젬] 더 뉴 마스터 V4</option>
								<option value="[로보락,삼성,LG]: 로봇청소기">[로보락,삼성,LG]: 로봇청소기</option>
								<option value="[소노시즌,쿠쿠]: 매트리스+프레임">[소노시즌,쿠쿠]: 매트리스+프레임</option>
								<option value="[쿠쿠]:펫풀패키지-드라이룸,공기청정기,급수기">[쿠쿠]:펫풀패키지-드라이룸,공기청정기,급수기</option>
								<option value="[쿠쿠]:얼음정수기">[쿠쿠]:얼음정수기</option>
								<option value="[쿠쿠]: 창문형 에어컨">[쿠쿠]: 창문형 에어컨</option>
								<option value="[에그2]: 하이엔드 디럭스 유모차 패키지">[에그2]: 하이엔드 디럭스 유모차 패키지</option>
							</select>
						</div>
						<div class="question_box">
							<select class="q_select" name="tadd2" required>
								<option value="" disabled selected>희망가전2</option>
								<option value="[애플]맥북 PRO 14">[애플]맥북 PRO 14</option>
								<option value="[애플]맥북 에어 15 노트북">[애플]맥북 에어 15 노트북</option>
								<option value="[애플]아이패드 에어11">[애플]아이패드 에어11</option>
								<option value="[LG] 86인치 UHD TV+27인치 스탠바이미">[LG] 86인치 UHD TV+27인치 스탠바이미</option>
								<option value="[LG] 65인치 OLED  TV+공기청정기">[LG] 65인치 OLED  TV+공기청정기</option>
								<option value="[LG] 75인치 QNED TV+ 제습기">[LG] 75인치 QNED TV+ 제습기</option>
								<option value="[LG] 오브제 안마의자 + 스텐바이미">[LG] 오브제 안마의자 + 스텐바이미</option>
								<option value="[LG] 시네빔+엑스붐 SET">[LG] 시네빔+엑스붐 SET</option>
								<option value="[LG] 오브제  스타일러+오브제 A9 청소기">[LG] 오브제  스타일러+오브제 A9 청소기</option>
								<option value="[LG]그램(17인치/15인치)노트북">[LG]그램(17인치/15인치)노트북</option>
								<option value="[LG] 퓨리케어 오브제 컬렉션 얼음정수기">[LG] 퓨리케어 오브제 컬렉션 얼음정수기</option>
								<option value="[LG]27인치 스탠바이미/ 스텐바이미GO">[LG]27인치 스탠바이미/ 스텐바이미GO</option>
								<option value="[LG] 식기 세척기">[LG] 식기 세척기</option>
								<option value="[MSI]게이밍노트북SET">[MSI]게이밍노트북SET</option>
								<option value="[삼성]갤럭시북4 Pro360 16인치(남은수량: 1개)">[삼성]갤럭시북4 Pro360 16인치(남은수량: 1개)</option>
								<option value="[삼성]갤럭시북4 울트라 16인치">[삼성]갤럭시북4 울트라 16인치</option>
								<option value="[삼성] 85인치 QLED TV+사운드바SET">[삼성] 85인치 QLED TV+사운드바SET</option>
								<option value="[삼성] 75인치 QLED TV+43인치 세리프TV">[삼성] 75인치 QLED TV+43인치 세리프TV</option>
								<option value="[삼성] 85인치 QLED TV+ 갤럭시 탭 A9">[삼성] 85인치 QLED TV+ 갤럭시 탭 A9</option>
								<option value="[삼성] 비스포크 패밀리 허브 냉장고">[삼성] 비스포크 패밀리 허브 냉장고</option>
								<option value="[삼성] 더프리미어 빔프로젝터">[삼성] 더프리미어 빔프로젝터</option>
								<option value="[삼성] 비스포크 AI 스팀 로봇 청소기">[삼성] 비스포크 AI 스팀 로봇 청소기</option>
								<option value="[삼성] 비스포크 슈드레서">[삼성] 비스포크 슈드레서</option>
								<option value="[삼성]더세리프TV+빔프로젝터SET">[삼성]더세리프TV+빔프로젝터SET</option>
								<option value="[삼성/LG]최신냉장고">[삼성/LG]최신냉장고</option>
								<option value="[삼성/LG]김치냉장고">[삼성/LG]김치냉장고</option>
								<option value="[삼성/LG]세탁기+건조기SET">[삼성/LG]세탁기+건조기SET</option>
								<option value="[삼성/LG]UHD+QLED TV 86~55">[삼성/LG]UHD+QLED TV 86~55</option>
								<option value="[삼성/LG]에어드레서/스타일러">[삼성/LG]에어드레서/스타일러</option>
								<option value="[삼성/LG]스탠드 에어컨">[삼성/LG]스탠드 에어컨</option>
								<option value="[삼성/LG]2in1에어컨(벽걸이포함)">[삼성/LG]2in1에어컨(벽걸이포함)</option>
								<option value="[다이슨] 플로어스탠드/모프스탠드">[다이슨] 플로어스탠드/모프스탠드</option>
								<option value="[다이슨/삼성/LG]청소기">[다이슨/삼성/LG]청소기</option>
								<option value="[다이슨/삼성/LG]공기청정기">[다이슨/삼성/LG]공기청정기</option>
								<option value="[다이슨]에어랩+드라이기">[다이슨]에어랩+드라이기</option>
								<option value="[바디프렌드/코지마/세라젬]안마의자">[바디프렌드/코지마/세라젬]안마의자</option>
								<option value="[아츠아크] 소파SET">[아츠아크] 소파SET</option>
								<option value="[세라젬] 파우제 M2+M4">[세라젬] 파우제 M2+M4</option>
								<option value="[세라젬] 더 뉴 마스터 V4">[세라젬] 더 뉴 마스터 V4</option>
								<option value="[로보락,삼성,LG]: 로봇청소기">[로보락,삼성,LG]: 로봇청소기</option>
								<option value="[소노시즌,쿠쿠]: 매트리스+프레임">[소노시즌,쿠쿠]: 매트리스+프레임</option>
								<option value="[쿠쿠]:펫풀패키지-드라이룸,공기청정기,급수기">[쿠쿠]:펫풀패키지-드라이룸,공기청정기,급수기</option>
								<option value="[쿠쿠]:얼음정수기">[쿠쿠]:얼음정수기</option>
								<option value="[쿠쿠]: 창문형 에어컨">[쿠쿠]: 창문형 에어컨</option>
								<option value="[에그2]: 하이엔드 디럭스 유모차 패키지">[에그2]: 하이엔드 디럭스 유모차 패키지</option>
							</select>
						</div>
					</div>
				</div>
	
				<div class="agBox">
					<label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="javascript:void(0);" class="btn-agreement">[자세히 보기]</a>
				</div>
	
				<div class="submit"><input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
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

	<div class="img-container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
	</div>

	<!-- swiper -->
	<div class="slide-box slide1">
		<div class="swiper mySwiper" id="topSwiper">
			<div class="swiper-wrapper">
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
			</div>
		</div>
	</div>
	<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
	<div class="slide-box slide2">
		<div class="swiper mySwiper" id="bottomSwiper">
			<div class="swiper-wrapper">
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_04.png"></div>
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_05.png"></div>
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_06.png"></div>
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_07.png"></div>
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_08.png"></div>
				<div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_09.png"></div>
			</div>
		</div>
	</div>
	
	<div class="description">
		<div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
		<p id="event-period"></p>
		<span>대상 : ${resVo.target}</span>
	</div>

	<div class="form">
        <form id="form-2" method="POST" accept-charset="utf-8">
			<div class="form_inner">
				<div class="notice">
					<p><b>신청불가 조건</b></p>
					<p>신용불량자 | 외국인 | 27세 미만 65세 이상</p>
				</div>
				<div class="db-box">
					<div class="formGroup">
						<div class="user_info user_name">
							<span class="legend">이&nbsp;&nbsp;&nbsp;름 |</span>
							<input type="text" name="name" id="name" class="inp" required  autocomplete="off" >
						</div>
						<div class="user_info user_phone">
							<span class="legend">연락처 |</span>
							<input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11">
						</div>
					</div>
		
					<div class="select-box">
						<div class="question_box">
							<select class="q_select" name="tadd1" required>
								<option value="" disabled selected>희망가전1</option>
								<option value="[애플]맥북 PRO 14">[애플]맥북 PRO 14</option>
								<option value="[애플]맥북 에어 15 노트북">[애플]맥북 에어 15 노트북</option>
								<option value="[애플]아이패드 에어11">[애플]아이패드 에어11</option>
								<option value="[LG] 86인치 UHD TV+27인치 스탠바이미">[LG] 86인치 UHD TV+27인치 스탠바이미</option>
								<option value="[LG] 65인치 OLED  TV+공기청정기">[LG] 65인치 OLED  TV+공기청정기</option>
								<option value="[LG] 75인치 QNED TV+ 제습기">[LG] 75인치 QNED TV+ 제습기</option>
								<option value="[LG] 오브제 안마의자 + 스텐바이미">[LG] 오브제 안마의자 + 스텐바이미</option>
								<option value="[LG] 시네빔+엑스붐 SET">[LG] 시네빔+엑스붐 SET</option>
								<option value="[LG] 오브제  스타일러+오브제 A9 청소기">[LG] 오브제  스타일러+오브제 A9 청소기</option>
								<option value="[LG]그램(17인치/15인치)노트북">[LG]그램(17인치/15인치)노트북</option>
								<option value="[LG] 퓨리케어 오브제 컬렉션 얼음정수기">[LG] 퓨리케어 오브제 컬렉션 얼음정수기</option>
								<option value="[LG]27인치 스탠바이미/ 스텐바이미GO">[LG]27인치 스탠바이미/ 스텐바이미GO</option>
								<option value="[LG] 식기 세척기">[LG] 식기 세척기</option>
								<option value="[MSI]게이밍노트북SET">[MSI]게이밍노트북SET</option>
								<option value="[삼성]갤럭시북4 Pro360 16인치(남은수량: 1개)">[삼성]갤럭시북4 Pro360 16인치(남은수량: 1개)</option>
								<option value="[삼성]갤럭시북4 울트라 16인치">[삼성]갤럭시북4 울트라 16인치</option>
								<option value="[삼성] 85인치 QLED TV+사운드바SET">[삼성] 85인치 QLED TV+사운드바SET</option>
								<option value="[삼성] 75인치 QLED TV+43인치 세리프TV">[삼성] 75인치 QLED TV+43인치 세리프TV</option>
								<option value="[삼성] 85인치 QLED TV+ 갤럭시 탭 A9">[삼성] 85인치 QLED TV+ 갤럭시 탭 A9</option>
								<option value="[삼성] 비스포크 패밀리 허브 냉장고">[삼성] 비스포크 패밀리 허브 냉장고</option>
								<option value="[삼성] 더프리미어 빔프로젝터">[삼성] 더프리미어 빔프로젝터</option>
								<option value="[삼성] 비스포크 AI 스팀 로봇 청소기">[삼성] 비스포크 AI 스팀 로봇 청소기</option>
								<option value="[삼성] 비스포크 슈드레서">[삼성] 비스포크 슈드레서</option>
								<option value="[삼성]더세리프TV+빔프로젝터SET">[삼성]더세리프TV+빔프로젝터SET</option>
								<option value="[삼성/LG]최신냉장고">[삼성/LG]최신냉장고</option>
								<option value="[삼성/LG]김치냉장고">[삼성/LG]김치냉장고</option>
								<option value="[삼성/LG]세탁기+건조기SET">[삼성/LG]세탁기+건조기SET</option>
								<option value="[삼성/LG]UHD+QLED TV 86~55">[삼성/LG]UHD+QLED TV 86~55</option>
								<option value="[삼성/LG]에어드레서/스타일러">[삼성/LG]에어드레서/스타일러</option>
								<option value="[삼성/LG]스탠드 에어컨">[삼성/LG]스탠드 에어컨</option>
								<option value="[삼성/LG]2in1에어컨(벽걸이포함)">[삼성/LG]2in1에어컨(벽걸이포함)</option>
								<option value="[다이슨] 플로어스탠드/모프스탠드">[다이슨] 플로어스탠드/모프스탠드</option>
								<option value="[다이슨/삼성/LG]청소기">[다이슨/삼성/LG]청소기</option>
								<option value="[다이슨/삼성/LG]공기청정기">[다이슨/삼성/LG]공기청정기</option>
								<option value="[다이슨]에어랩+드라이기">[다이슨]에어랩+드라이기</option>
								<option value="[바디프렌드/코지마/세라젬]안마의자">[바디프렌드/코지마/세라젬]안마의자</option>
								<option value="[아츠아크] 소파SET">[아츠아크] 소파SET</option>
								<option value="[세라젬] 파우제 M2+M4">[세라젬] 파우제 M2+M4</option>
								<option value="[세라젬] 더 뉴 마스터 V4">[세라젬] 더 뉴 마스터 V4</option>
								<option value="[로보락,삼성,LG]: 로봇청소기">[로보락,삼성,LG]: 로봇청소기</option>
								<option value="[소노시즌,쿠쿠]: 매트리스+프레임">[소노시즌,쿠쿠]: 매트리스+프레임</option>
								<option value="[쿠쿠]:펫풀패키지-드라이룸,공기청정기,급수기">[쿠쿠]:펫풀패키지-드라이룸,공기청정기,급수기</option>
								<option value="[쿠쿠]:얼음정수기">[쿠쿠]:얼음정수기</option>
								<option value="[쿠쿠]: 창문형 에어컨">[쿠쿠]: 창문형 에어컨</option>
								<option value="[에그2]: 하이엔드 디럭스 유모차 패키지">[에그2]: 하이엔드 디럭스 유모차 패키지</option>
							</select>
						</div>
						<div class="question_box">
							<select class="q_select" name="tadd2" required>
								<option value="" disabled selected>희망가전2</option>
								<option value="[애플]맥북 PRO 14">[애플]맥북 PRO 14</option>
								<option value="[애플]맥북 에어 15 노트북">[애플]맥북 에어 15 노트북</option>
								<option value="[애플]아이패드 에어11">[애플]아이패드 에어11</option>
								<option value="[LG] 86인치 UHD TV+27인치 스탠바이미">[LG] 86인치 UHD TV+27인치 스탠바이미</option>
								<option value="[LG] 65인치 OLED  TV+공기청정기">[LG] 65인치 OLED  TV+공기청정기</option>
								<option value="[LG] 75인치 QNED TV+ 제습기">[LG] 75인치 QNED TV+ 제습기</option>
								<option value="[LG] 오브제 안마의자 + 스텐바이미">[LG] 오브제 안마의자 + 스텐바이미</option>
								<option value="[LG] 시네빔+엑스붐 SET">[LG] 시네빔+엑스붐 SET</option>
								<option value="[LG] 오브제  스타일러+오브제 A9 청소기">[LG] 오브제  스타일러+오브제 A9 청소기</option>
								<option value="[LG]그램(17인치/15인치)노트북">[LG]그램(17인치/15인치)노트북</option>
								<option value="[LG] 퓨리케어 오브제 컬렉션 얼음정수기">[LG] 퓨리케어 오브제 컬렉션 얼음정수기</option>
								<option value="[LG]27인치 스탠바이미/ 스텐바이미GO">[LG]27인치 스탠바이미/ 스텐바이미GO</option>
								<option value="[LG] 식기 세척기">[LG] 식기 세척기</option>
								<option value="[MSI]게이밍노트북SET">[MSI]게이밍노트북SET</option>
								<option value="[삼성]갤럭시북4 Pro360 16인치(남은수량: 1개)">[삼성]갤럭시북4 Pro360 16인치(남은수량: 1개)</option>
								<option value="[삼성]갤럭시북4 울트라 16인치">[삼성]갤럭시북4 울트라 16인치</option>
								<option value="[삼성] 85인치 QLED TV+사운드바SET">[삼성] 85인치 QLED TV+사운드바SET</option>
								<option value="[삼성] 75인치 QLED TV+43인치 세리프TV">[삼성] 75인치 QLED TV+43인치 세리프TV</option>
								<option value="[삼성] 85인치 QLED TV+ 갤럭시 탭 A9">[삼성] 85인치 QLED TV+ 갤럭시 탭 A9</option>
								<option value="[삼성] 비스포크 패밀리 허브 냉장고">[삼성] 비스포크 패밀리 허브 냉장고</option>
								<option value="[삼성] 더프리미어 빔프로젝터">[삼성] 더프리미어 빔프로젝터</option>
								<option value="[삼성] 비스포크 AI 스팀 로봇 청소기">[삼성] 비스포크 AI 스팀 로봇 청소기</option>
								<option value="[삼성] 비스포크 슈드레서">[삼성] 비스포크 슈드레서</option>
								<option value="[삼성]더세리프TV+빔프로젝터SET">[삼성]더세리프TV+빔프로젝터SET</option>
								<option value="[삼성/LG]최신냉장고">[삼성/LG]최신냉장고</option>
								<option value="[삼성/LG]김치냉장고">[삼성/LG]김치냉장고</option>
								<option value="[삼성/LG]세탁기+건조기SET">[삼성/LG]세탁기+건조기SET</option>
								<option value="[삼성/LG]UHD+QLED TV 86~55">[삼성/LG]UHD+QLED TV 86~55</option>
								<option value="[삼성/LG]에어드레서/스타일러">[삼성/LG]에어드레서/스타일러</option>
								<option value="[삼성/LG]스탠드 에어컨">[삼성/LG]스탠드 에어컨</option>
								<option value="[삼성/LG]2in1에어컨(벽걸이포함)">[삼성/LG]2in1에어컨(벽걸이포함)</option>
								<option value="[다이슨] 플로어스탠드/모프스탠드">[다이슨] 플로어스탠드/모프스탠드</option>
								<option value="[다이슨/삼성/LG]청소기">[다이슨/삼성/LG]청소기</option>
								<option value="[다이슨/삼성/LG]공기청정기">[다이슨/삼성/LG]공기청정기</option>
								<option value="[다이슨]에어랩+드라이기">[다이슨]에어랩+드라이기</option>
								<option value="[바디프렌드/코지마/세라젬]안마의자">[바디프렌드/코지마/세라젬]안마의자</option>
								<option value="[아츠아크] 소파SET">[아츠아크] 소파SET</option>
								<option value="[세라젬] 파우제 M2+M4">[세라젬] 파우제 M2+M4</option>
								<option value="[세라젬] 더 뉴 마스터 V4">[세라젬] 더 뉴 마스터 V4</option>
								<option value="[로보락,삼성,LG]: 로봇청소기">[로보락,삼성,LG]: 로봇청소기</option>
								<option value="[소노시즌,쿠쿠]: 매트리스+프레임">[소노시즌,쿠쿠]: 매트리스+프레임</option>
								<option value="[쿠쿠]:펫풀패키지-드라이룸,공기청정기,급수기">[쿠쿠]:펫풀패키지-드라이룸,공기청정기,급수기</option>
								<option value="[쿠쿠]:얼음정수기">[쿠쿠]:얼음정수기</option>
								<option value="[쿠쿠]: 창문형 에어컨">[쿠쿠]: 창문형 에어컨</option>
								<option value="[에그2]: 하이엔드 디럭스 유모차 패키지">[에그2]: 하이엔드 디럭스 유모차 패키지</option>
							</select>
						</div>
					</div>
				</div>
	
				<div class="agBox">
					<label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="javascript:void(0);" class="btn-agreement">[자세히 보기]</a>
				</div>
	
				<div class="submit"><input type="image" onclick="fnForm('form-2')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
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
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div> -->
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function(){
		/* 기간항목 start */
		initDate();
        //드레그, 우클릭 방지
        blockSourceView()
    })

	var topSwiper = new Swiper("#topSwiper", {
		// spaceBetween: 30,
		centeredSlides: true,
		autoplay: {
			delay: 2500,
			disableOnInteraction: false,
		},
	});

	var bottomSwiper = new Swiper("#bottomSwiper", {
		// spaceBetween: 30,
		centeredSlides: true,
		autoplay: {
			delay: 2500,
			disableOnInteraction: false,
		},
	});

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

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector('select[name="tadd1"]');
		if (!selectedRadio1) {
			alert("설문1을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

		let selectedRadio2 = procForm.querySelector('select[name="tadd2"]');
		if (!selectedRadio2) {
			alert("설문2 선택해주세요.");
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