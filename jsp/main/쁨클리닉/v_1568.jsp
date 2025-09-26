<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
 * {letter-spacing: -0.04em; box-sizing: border-box; font-family: 'MinSans', sans-serif;}
#wrap {overflow: hidden; background: #eee;}
body {font-size: 10px;}

:root {
    --main-border-color: #ddd;

    --color-pink: #fe178e;

    --q_color:#7cbfd5;

    --marking-color: #d8f2fb;
}

.form {position: relative; background-color: transparent;}

/* 상단 슬라이드 */
.swiper_bg {background: #ffeff2;}
#mySwiper { padding: 5% 0%; width: 80%;}
#mySwiper .swiper-wrapper {}
#mySwiper .swiper-slide {}
#mySwiper .swiper-slide img {width: 100%;}

/* 설문 셀렉 원 공통 CSS */
.form .question_box .q_select .select_label .sel-circle--outer {--circle-size: 3.5em; position: relative; padding: 0.6em; width: var(--circle-size); height: var(--circle-size); border-radius: 999px; border: 0.15em solid #3c3c3c; background-color: #fff;}
.form .question_box .q_select .select_label .sel-circle--outer .sel-circle--inner {width: 100%; height: 100%; border-radius: 999px; background-color: #fff;}
.form .question_box .q_select .select_label:has(.inp:checked) .sel-circle--outer {border-color: var(--color-pink);}
.form .question_box .q_select .select_label:has(.inp:checked) .sel-circle--outer .sel-circle--inner {background-color: var(--color-pink);}

/* 설문 CSS */
.form .question_box {padding: 5em 3em 4em; background-color: #2e2e2e;}
.form .question_box .img-area {width: 70%; margin: 0 auto;}
.form .question_box .question {width: 100%; margin: 4% auto 2%;}
.form .question_box .question img {width: 100%;}
.form .question_box .q_select {display: flex; align-items: center; justify-content: center; gap: 10%;}
.form .question_box .q_select label {}
.form .question_box .q_select label span {font-size: 3.5em; color: #fff;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}

.form .formContents {padding: 0 4em 2.5em; background-color: #2e2e2e;}

/* input_box CSS */
.form .input_box {}
.form .input_box .input_row {border-radius: 1em; background-color: #515151; display: flex; align-items: center; padding: 2% 4%; margin-bottom: 2%; border: 1px solid #828282;}
.form .input_box .input_row .title {font-size: 2em; width: 25%; display: block; color: #fff;}
.form .input_box .input_row .title::after {content: ''; background: #828282; width: 1px; height: 25px; display: inline-block; float: right;}
.form .input_box .input_row:last-child {grid-column: 1/3;}
.form .input_box .input_row .inp {width: 100%; font-size: 2em; color: #fff; padding-left: 2%;}

/* submit CSS */
.form .submit {padding: 0; cursor: pointer; display: flex; gap: 2%; width: 100%; margin: 3% 0;}
.form .submit input[type="image"] {width: 49%;}

.form .description {font-size: 1.6em; color: #fff;}
.form .description.top {margin-bottom: 0.7em;}
.form .description.bottom {margin-top: 0.7em;}
.form .agBox {margin: 1em auto; font-size: 1.6em; width: 100%; color: #fff;}
.form .agreement {font-size: 1.6em;}
.form input[type="checkbox"] + span:before {border: 1px solid #fff;}

/* 실시간 신청 현황 */
.sign_wrap {width: max-content; overflow: hidden; background: #eeeeee;}
.subscribe_txt {width: 45%; margin: 5% auto 2%;}
.sign {padding: 1% 0; display: flex; overflow: hidden; background: #eeeeee; gap: 24rem;}
.subscribe {background: none; display: flex; gap: 2em; padding: 0; width: max-content; flex-shrink: 0; animation: slide 30s linear infinite;}
.subscribe .content {border-radius: 1em; padding: 2em; flex-shrink: 0; border-bottom: none; background: #fff; font-size: 1.6em;}
.subscribe .content .msg { padding: 10% 0;}

/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}

@media screen and (max-width: 768px){
    body {font-size: 1.25vw;}

    .form .agreement, .form .description {font-size: 2.8vw;}
    .form .agBox {font-size: 2.6vw;}
    .subscribe_group .content {font-size: 2.4vw;}
}

@media screen and (max-width: 430px){
    .form .question_box .q_select label span {font-size: 3.5em;}
    .form .input_box .input_row .title,
    .form .input_box .input_row .inp {font-size: 3em;}
    .subscribe .content {font-size: 2.6em; padding: 1em;}
    .subscribe .content .msg {padding: 5% 0;}
    .subscribe_txt {margin: 5% auto;}
}
</style>
<!--플러그인 필수 css cdn 연결-->
<link rel="stylesheet" href="https://unpkg.com/swiper/swiper-bundle.css">
<link rel="stylesheet" href="https://unpkg.com/swiper/swiper-bundle.min.css">
<!--플러그인 필수 JS cdn 연결-->
<script src="https://unpkg.com/swiper/swiper-bundle.js"></script>
<script src="https://unpkg.com/swiper/swiper-bundle.min.js"></script>

<div id="wrap"> 
	<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    <div class="swiper_bg">
        <div class="swiper" id="mySwiper">
            <div class="swiper-wrapper">
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
            </div>
        </div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

            <div class="question_box">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" class="inp" value="검버섯"><span>검버섯</span></label>
                    <label><input type="radio" name="tadd1" class="inp" value="흑자"><span>흑자</span></label>
                    <label><input type="radio" name="tadd1" class="inp" value="홍조"><span>홍조</span></label>
                    <label><input type="radio" name="tadd1" class="inp" value="기타"><span>기타</span></label>
                </div>
            </div>
            
            <div class="formContents">
                <div class="input_box">
                    <label class="input_row">
                        <span class="title">이름</span>
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" maxlength="7" placeholder="이름">
                    </label>
                    <label class="input_row">
                        <span class="title">나이</span>
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이" data-min="20" data-max="65">
                    </label>
                    <label class="input_row">
                        <span class="title">전화번호</span>
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호('-'없이)">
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
                        <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                        <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                        <br/>
                        <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                    </ol>
                </div>

                <div class="submit">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
                </div>

                <div class="description">
                    <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일까지")?></p>
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 : ${resVo.target} </span>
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
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div> -->
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
    </div>

    <div class="form">
        <form id="form-2" method="POST" accept-charset="utf-8">

            <div class="question_box">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" class="inp" value="검버섯"><span>검버섯</span></label>
                    <label><input type="radio" name="tadd1" class="inp" value="흑자"><span>흑자</span></label>
                    <label><input type="radio" name="tadd1" class="inp" value="홍조"><span>홍조</span></label>
                    <label><input type="radio" name="tadd1" class="inp" value="기타"><span>기타</span></label>
                </div>
            </div>
            
            <div class="formContents">
                <div class="input_box">
                    <label class="input_row">
                        <span class="title">이름</span>
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" maxlength="7" placeholder="이름">
                    </label>
                    <label class="input_row">
                        <span class="title">나이</span>
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이" data-min="20" data-max="65">
                    </label>
                    <label class="input_row">
                        <span class="title">전화번호</span>
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호('-'없이)">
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
                        <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                        <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                        <br/>
                        <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                    </ol>
                </div>

                <div class="submit">
                    <input type="image" onclick="fnForm('form-2');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                    <input type="image" onclick="fnForm('form-2');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
                </div>

                <div class="description">
                    <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일까지")?></p>
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 : ${resVo.target} </span>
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

    <!-- 신청자 현황 -->
    <div class="img-area subscribe_txt"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.png"></div>
    <div class="sign_wrap">
        <div class="subscribe_group marquee__group subscribe"></div>
    </div>
        
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>

</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
		getComment(`${eventSeq}`);
	});

    //댓글 마퀴
    function returnComment(resultData, meoreData){
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '</div>';
                
                $(obj).append(html);
            }
        });
    }

    // 슬라이드
    var topSlide = new Swiper("#mySwiper", {
        spaceBetween: 30,
        centeredSlides: true,
        autoplay: {
            delay: 2500,
            disableOnInteraction: false,
        },
        loop: true,
    });

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}
		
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
			,'add1': '설문'
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>