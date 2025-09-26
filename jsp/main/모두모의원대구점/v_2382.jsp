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
/* 공통 */
#wrap {background: #fff; font-family: 'Pretendard'; max-width:600px; overflow: hidden; height:100vh; }
#wrap .formContents {z-index: 1;}
.page {background-color: #f3f0ec;}
.page:not(#page-1){display:none; padding: 10% 5% 5%;}
#page-1 {background-color: #f3f0ec; padding-bottom: 5%;}
#page-5 {width: 100%;}
.pointColor {color: #156dff; font-weight: 700;}
#form-1 {display: flex; flex-direction: column; height: 100%;}

.top-img {width: 100%;}
.paging {width: 80%; margin: 0 auto; display: flex; justify-content: center; gap: 2%;}
.paging img {width: 100%;}
.bg {background: #698088; border-radius: 0.8em; padding: 8% 5% 5%; position: relative; top: -35px;}

/* 상단 롤링 */
.slide-box {width: 80%; margin: 0 auto;}
.mySwiper {position: absolute !important; top: 25%; left: 51%; transform: translateX(-50%); width: 100%; height: 50% !important;}
.swiper-wrapper {}
.swiper-wrapper .swiper-slide {text-align: center; width: 100%;}
.swiper-wrapper .swiper-slide img {width: 60%;}

/* 상단 카운트 */
.count-box {position: relative; z-index: 1;}
.count-box .count-txt {position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); font-size: 150%;}
.count-txt #count {color: #0072ee; font-weight: 700;}
.count-box .img-area {width: 50%; margin: 0 auto;}

/* 설문 영역 */
.question {font-size: 250%; text-align: center; padding-bottom: 5%; line-height: 1.2;}
.question b {font-weight: 800;}
.question_box .q_select {display: flex; flex-flow: row wrap; gap: 2%;}
.question_box .q_select label {width: 49%; margin-bottom: 2%;}
.question_box .q_select label img {width: 100%;}

/* 마지막 페이지 db 단 */
.form {height: 100%; }
.form .formGroup {}
.form .formGroup .table_box {width: 100%; margin-top: 2.5%; border-radius: 5px; box-sizing: border-box;}
.form .formGroup .table_box .table-item {display: flex; align-items: center; background: #fff; border: 1px solid #ddd; padding: 1.5% 4%; }
.form .formGroup .table_box .table-item + .table-item {margin-top: 3%;}
.form .formGroup .table_box .table-item label {flex-shrink: 0; font-size: 130%; font-weight: 700; width: 25%;}
.form .formGroup .table_box input {padding: 3% 0; font-size: 150%;}
.form .formGroup .table_box input::placeholder {color: #959595;}

/* 이벤트기간, 대상, 안심문구 */
.form .description {padding-top: 3%;}
.form .description p,
.form .description .ad_txt,
.form .description span {font-size: 80%; font-weight: normal;}

.form .submit {width: 80%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

/* 개인정보처리방침 */
.form .agBox {font-size: 115%; padding: 0% 0 5%; line-height: 1.3; margin: 0 auto;}
.form .agBox a {text-decoration: underline;}

/* 성별,연령,고민사항 */
.result_box{width:100%; margin:0 auto; padding:0; box-sizing:border-box;}
.result_box .img-area {width: 123%; position: relative; left: -11%;}
.result_box .img-area img {width: 100%;}
.result_box .result_vals {margin:5% 0 3%; padding: 6% 7%; font-size: 38px; font-weight: 600; background-color:#fffde8; border-radius: 7px; border:inherit; border: 1px solid #000;}
.result_box .result_vals li {display: flex; justify-content: space-between; letter-spacing: -2px;}
.result_box .result_vals li:not(:last-child){margin-bottom: 3%;}
.result_box .result_vals .output{text-align:right; color:#ff4646;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 90%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

/* 커서 */
.cursor_box{position: relative; border: 1px solid #000; border-radius: 5px; padding: 3%; background-color: #fff; font-size: 150%; display: flex; justify-content: center; font-weight: 700;}
.cursor_box::after{position: absolute; top: 50%; left: 40%; transform: translate(-50%, -50%); display: block; content: ''; width: 2px; height: 21px; background-color: #111; animation: blink-effect 1s step-end infinite;}
.cursor_box span:not(.point) {display: inline-block; width: 50%; text-align: right;}

/* 신청현황 */
.subscribe-wrap {background: #fff; padding: 7% 5% 5%;}
.subscribe-wrap .sub-txt {display: block; text-align: center; font-size: 230%; font-weight: 700;}
.subscribe-wrap .img-area {width: 60%; margin: 0 auto;}
.subscribe {height: 200px; max-height: 45vh; overflow: hidden; margin-top: 3%; padding: 0;}
.subscribe .content {padding: 0.7em 0.7em; display: flex; align-items: center; border-bottom: 1px solid #ccc; margin: 1% 0; justify-content: space-between; background: #f3f3f3; font-weight: 400; border-bottom: none;}
.subscribe .content > div {padding: 0; width: 33%;}
.subscribe .content > div.name {width: 17%; margin-right: 0;}
.subscribe .content > div.add1, .subscribe .content > div.add2, .subscribe .content > div.add3, .subscribe .content > div.add1 {width: 33%; margin-right: 0;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content .add1 {width: 15%;}
.subscribe .content .text { text-align: center; background: #ff4646; width: 15%; padding: 0.2em 0.2em; color: #fff; border-radius: 5px;}
.yellow-bg { background-color: #000 !important;}

@keyframes blink-effect {
    50% {opacity: 0;}
}

@media screen and (max-width: 640px){
}
@media screen and (max-width: 480px){
    .count-box .count-txt {font-size: 95%;}
    .form .agBox {font-size: 125%;}
    .question {font-size: 200%; padding: 5% 0;}
    .form .submit {width: 90%;}
    .result_box .result_vals li {font-size: 60%;}
    .page:not(#page-1) {padding: 5%;}
}

@media screen and (max-width: 395px){
}
@media screen and (max-width: 375px){
}

.full-height {height: calc(var(--vh, 1vh) * 100); height: 100dvh;}

</style>
<!-- swiper -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- swiper end -->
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
            <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li><br>
            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
        </ol>
	</div>	
</div>
<div id="wrap" class="full-height">
    <div class="form">
        <form id="form-1" method="POST" action="" accept-charset="utf-8">

        <!-- 상단 롤링 -->
        <div class="container">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>      
        </div>
        
        <div class="formContents">
            
            <!-- <div class="count-box">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
                <div class="count-txt">오늘 <span id="count"></span>이 신청하였습니다.</div>
            </div> -->
            
            <section class="page" id="page-1">
                <div class="img-area top-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
                <div class="img-area top-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
                <div class="agBox">
                    <span><a href="#" class="btn-agreement">개인정보수집이용동의</a> 후 혜택을 받으세요 </span>
                </div>
                <div class="paging">
                    <div class="next"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_next.png"></div>
                </div>
            </section>

            <section class="page" id="page-2">
                <div class="question_box">
                    <div class="question">
                        <b>본인의 연령대</b>를<br> 선택해 주세요
                    </div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="20대" data-output="#output1"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_01_off.png"></label>
                        <label><input type="radio" name="tadd1" value="30대" data-output="#output1"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_02_off.png"></label>
                        <label><input type="radio" name="tadd1" value="40대" data-output="#output1"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_03_off.png"></label>
                        <label><input type="radio" name="tadd1" value="50대 이상" data-output="#output1"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_04_off.png"></label>
                    </div>
                </div>
            </section>

            <section class="page" id="page-3">
                <div class="question_box">
                    <div class="question">
                        <b>본인의 모발 유형</b>을<br> 선택해 주세요
                    </div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd2" value="곱슬" data-output="#output2"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_off.png"></label>
                        <label><input type="radio" name="tadd2" value="반곱슬" data-output="#output2"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_off.png"></label>
                        <label><input type="radio" name="tadd2" value="직모" data-output="#output2"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_off.png"></label>
                        <label><input type="radio" name="tadd2" value="모르겠음" data-output="#output2"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_off.png"></label>
                    </div>
                </div>
            </section>

            <section class="page" id="page-4">
                <div class="question_box">
                    <div class="question">
                        <b>희망하는 부위</b>를<br>선택해 주세요
                    </div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd3" value="이마" data-output="#output3"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_01_off.png"></label>
                        <label><input type="radio" name="tadd3" value="정수리" data-output="#output3"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_02_off.png"></label>
                        <label><input type="radio" name="tadd3" value="헤어라인" data-output="#output3"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_03_off.png"></label>
                        <label><input type="radio" name="tadd3" value="기타" data-output="#output3"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_04_off.png"></label>
                    </div>
                </div>
            </section>


            <section class="page" id="page-5">
                <div class="result_box basic_box">
                    <ul class="result_vals">
                        <li>
                            <span class="result_subtitle">연령 :</span>
                            <span id="tadd1-output" class="output"></span>
                        </li>
                        <li>
                            <span class="result_subtitle">모발 유형 :</span>
                            <span id="tadd2-output" class="output"></span>
                        </li>
                        <li>
                            <span class="result_subtitle">희망 부위 :</span>
                            <span id="tadd3-output" class="output"></span>
                        </li>
                    </ul>
                    <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png"></div> -->
                    <!-- <div class="cursor_box">
                        <span class="point">예상</span> 비용: <span>원</span>
                    </div> -->
                </div>       

                <div class="formGroup">
                    <div class="table_box">
                        <span class="table-item">
                            <label for="">이름</label>
                            <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="성함을 입력해주세요"/>
                        </span>
                        <span class="table-item">
                            <label for="">전화번호</label>
                            <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요"/>
                        </span>
                    </div>
                </div>

                <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" /></div>

                <div class="description">
                    <p id="event-period">이벤트 기간 : </p>
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span id="target">대상 : ${resVo.target}</span>
                </div>
            </section>
        </div>

        <div class="subscribe-wrap">
            <span class="sub-txt">실시간 신청 현황</span>
            <div class="subscribe" data-limit=""></div>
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
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`); // 댓글 관련 함수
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

    // Comment Start
    function returnComment(resultData, meoreData){
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in resultData) {
				var statusText = Math.random() < 0.5 ? '접수중' : '신청완료'; // 랜덤으로 '접수중' 또는 '접수완료' 선택
				var backgroundClass = statusText === '신청완료' ? 'yellow-bg' : ''; // '접수완료'일 경우에만 클래스 추가
				var html  = '<div class="content" data-id="'+ data[v].seq +'">';
					html += '	<div class="date">'+ data[v].regDate +'</div>';
					html += '	<div class="name">'+ data[v].name +'</div>';
					html += '	<div class="add1">'+ data[v].add2 + '/' + data[v].add3 +'</div>';
					html += '    <div class="text ' + backgroundClass + '">' + statusText + '</div>'; // 랜덤 텍스트 및 클래스 적용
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

    // Comment End

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
    });

    //add1 이미지 on/off 변경
    $('input[name*="tadd"]').bind('click', function() {
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    $('.formContents').css({display: 'flex', height: '100%'});
    $('#page-1').css({flexGrow: 1});

    // 다음페이지 이동
    function moveNextPage(page_num){
        var $section = $('#page-'+page_num).closest('section');
        setTimeout(function() {
            $section.hide();
            $section.next().show();

            $('.formContents').css({display: 'flex', height: 'auto'});

            if(page_num == 4){
                $('.top-img').css({display: 'none'});
            }
            $('.subscribe-wrap').css({display: 'block'});
        }, 300);
    }
    
    $('.subscribe-wrap').css({display: 'none'})

    // 페이지 경우의 수에 따른 클릭 이벤트
    $('.next, input[name*="tadd"]').on('click', function(){
        var page_num = $('.page:visible').index() + 1;
        if(page_num == 1){
            if($(this).parents('.page').find('input').val() !== ""){
                moveNextPage(page_num);
            }
            else{
                alert("이름을 입력해주세요");
                $(this).parents('.page').find('input').focus();
            }
        }
        else if(page_num == 2){
            moveNextPage(page_num);
        }
        else if(page_num == 3){
            moveNextPage(page_num);
        }
        else if(page_num == 4){
            moveNextPage(page_num);
            $('#wrap').css({overflowY: 'scroll'});
        }
        else if(page_num == 5){
            if($(this).parents('.page').find('input').is(':checked') == true){
                moveNextPage(page_num);
                
            }
            else{
                alert("항목을 선택해주세요");
            }
        }
    });

    function displayChecked(name, outputSelector) {
        const checkboxes = $('input[name="' + name + '"]');
        const checkedValues = checkboxes.filter(':checked').map(function() {
            return this.value;
        }).get();

        let output = '';
        for (let i = 0; i < checkedValues.length; i++) {
            output += checkedValues[i];
            if (i < checkedValues.length - 1) {
                output += ', ';
                // 한 줄에 두 단어 이상일 경우 줄바꿈
                if ((i + 1) % 3 === 0 && checkedValues.length > 2) {
                    output += '<br>';
                }
            }
        }
        $(outputSelector).html(output);
    }

    $('input[name^="tadd"]').on('click', function() {
        const name = $(this).attr('name');
        const outputSelector = '#' + name.replace('[]', '') + '-output';
        displayChecked(name, outputSelector);
    });

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector('input[name="tadd1"]:checked');
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

        let selectedRadio2 = procForm.querySelector('input[name="tadd2"]:checked');
		if (!selectedRadio2) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		}

        let selectedRadio3 = procForm.querySelector('input[name="tadd3"]:checked');
		if (!selectedRadio3) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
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
			,'add3': '설문3'
			// ,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>