<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {background: #ececec;}

/* 비디오 영역 */
.video_container {position: relative;}
.video_container video {position: absolute; top: 2.6%; left: 50%; transform: translateX(-50%); width: 92.91%;}

/* 슬라이드 영역 */
.top_slide_box {}
.slide_container {padding: 5% 0;}
#top_slide {width: 90%;}
#top_slide .swiper-wrapper .swiper-slide.slide img {width: 100%;}

.bottom_slide_box {position: relative;}
#bottom_slide {position: absolute; top: 28%; left: 50%; transform: translateX(-50%); width: 90%;}
#bottom_slide .swiper-wrapper .swiper-slide.slide img {width: 100%;}

/* 설문영역 */
.form_inner {padding: 5%; background: #1b375c;}
.form_inner .question_box {margin-bottom: 5%;}
.form_inner .question_box .question{width: 90%; margin-bottom: 3%; padding-left: 3%;}
.form_inner .question_box .question img{width: 100%;}
.form_inner .question_box .q_select {display: flex; align-items: center; justify-content: center; gap: 1%;}
.form_inner .question_box .q_select label {width: auto;}
.form_inner .question_box .q_select label img {width: 100%;}
.form_inner .question_box:not(:first-child) .q_select label:not(:last-child){margin-right: 5%;}
.form_inner .question_box .q_select label span {font-size: 2em; color: #fff;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}

/* db영역 */
.formGroup {}
.form .description {color: #fff;}
.formGroup .db-box{}
.formGroup .db-box .user-info{}
.formGroup .db-box .user-info.user-top {display: flex;}
.formGroup .db-box .user-info.user-top input:nth-child(1){border-top-right-radius: 0; border-bottom-right-radius: 0; border-bottom-left-radius: 0;}
.formGroup .db-box .user-info.user-top input:nth-child(2){border-top-left-radius: 0; border-bottom-left-radius: 0; border-bottom-right-radius: 0; border-left: none;}
.formGroup .db-box .user-info.user-bottom input {border-top-left-radius: 0; border-top-right-radius: 0;}
.formGroup .db-box .user-info input {font-size: 1.2em; padding: 3%; border-radius: 0.8em; background: #2c4a71; border: solid 1px #3f6391; text-align: center; color: #fff;}
.formGroup .db-box .user-info input::placeholder {color: #fff;}

/* 결과영역 */
.result_box {position: relative;}
#result {position: absolute; top: 19%; left: 12%; font-size: 1.8em;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto; color: #fff;}

.form .submit {width: 100%; margin: 3% auto; display: flex; gap: 2%;}
.form .submit input[type="image"] {width: 49%;}

@media screen and (max-width: 430px){
    .form_inner .question_box .q_select label span {font-size: 1.4em;}
    #result {font-size: 1.2em;}
}

@media screen and (max-width: 395px){
}
</style>

<!-- swiper -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- swiper -->
<div id="wrap">
    <div class="video_container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    </div>
    <div class="slide_container">
        <div class="top_slide_box">
            <div class="swiper" id="top_slide">
                <div class="swiper-wrapper">
                    <div class="swiper-slide slide slide1"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                    <div class="swiper-slide slide slide2"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                    <div class="swiper-slide slide slide3"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
                </div>
            </div>
        </div>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">             
        <div class="form_inner">
            <div class="question_container">
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="유두 및 유륜만 볼록하게 나옴"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                        <label><input type="radio" name="tadd1" value="가슴 일부가 돌출되어 있음"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                        <label><input type="radio" name="tadd1" value="돌출과 처짐이 동반 됨"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
                    </div>
                </div>
    
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd2" value="예"><span>예</span></label>
                        <label><input type="radio" name="tadd2" value="아니요"><span>아니요</span></label>
                        <label><input type="radio" name="tadd2" value="모름"><span>모름</span></label>
                    </div>
                </div>
            </div>

            <div class="formGroup">
                <div class="db-box">
                    <div class="user-info user-top">
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름">
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                    </div>
                    <div class="user-info user-bottom">
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호">
                    </div>
                </div>

                <div class="agBox">
                    <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                </div>
                <div class="agreement">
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
                <div class="result_box">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
                    <span id="result"></span>
                    <script>$('input[name="name"]').keyup(function(){$("#result").text($('input[name="name"]').val());});</script>
                </div>
                <div class="submit">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
                </div>
                <div class="description">
                    <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span id="target">대상 : ${resVo.target}</span>
                </div>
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
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    // 슬라이드
	const top_swiper = new Swiper("#top_slide", {
        slidesPerView: 1,
        spaceBetween: 20,
        centeredSlides: true,
        speed: 700, // 슬라이드 전환 속도 (밀리초)
		initialSlide: 1,
		autoHeight: true,
		autoplay: {
		delay: 2000,
		disableOnInteraction: false,
		},
		loop:true,
	})

    
    //설문 클릭시 이미지 on/off
    $('input[name="tadd1"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    //새로운 submit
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
		
		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>