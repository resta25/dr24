<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
font-family: 'GmarketSansMedium';
src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff');
font-weight: normal;
font-style: normal;
}
#wrap {font-family: 'noto serif'; background: #fff;}
.form {background: #111;}

/* top 슬라이드 */
.top_bg {background: url("//static.resta.co.kr/event/v_${eventSeq}/bg_01.png") no-repeat center / 100% 100%;}
.top_bg .title {width: 35%; padding-bottom: 0.5em;}
#topSlide {width: 90%; margin: 0 auto; padding: 5% 0;}
/* #topSlide .swiper-wrapper {padding-top: 2em;} */
#topSlide .swiper-wrapper .swiper-slide img {width: 100%;}
/* top 슬라이드 버튼 커스텀 */
#topSlide .swiper-button-next {background: url("//static.resta.co.kr/event/v_${eventSeq}/arrow_02.png") no-repeat center / 100%; top: 12%;}
#topSlide .swiper-button-next::after {display: none;}
#topSlide .swiper-button-prev {background: url("//static.resta.co.kr/event/v_${eventSeq}/arrow_01.png") no-repeat center / 100%; top: 12%; left: 90%;}
#topSlide .swiper-button-prev::after {display: none;}
.swiper-button-disabled {opacity: 1 !important;}

/* bottom 슬라이드 */
.bottom_bg {background: url("//static.resta.co.kr/event/v_${eventSeq}/bg_02.png") no-repeat center / 100% 100%;}
.bottom_bg .title {width: 35%; padding-bottom: 0.5em;}
#bottomSlide {width: 90%; margin: 0 auto; padding-top: 5%;}
#bottomSlide .swiper-wrapper {padding-top: 1.5em;}
#bottomSlide .swiper-wrapper .swiper-slide img {width: 100%;}
/* bottom 슬라이드 버튼 커스텀 */
#bottomSlide .swiper-button-next {background: url("//static.resta.co.kr/event/v_${eventSeq}/arrow_02.png") no-repeat center / 100%; top: 12%;}
#bottomSlide .swiper-button-next::after {display: none;}
#bottomSlide .swiper-button-prev {background: url("//static.resta.co.kr/event/v_${eventSeq}/arrow_01.png") no-repeat center / 100%; top: 12%; left: 90%;}
#bottomSlide .swiper-button-prev::after {display: none;}

/* form 영역 */
.form_inner {padding: 5% 10%;}
.txt {width: 40%; margin: 0 auto 5%;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup .user_info {padding-bottom: 2%;}
.formGroup .user_info input {font-size: 150%; background: #d3d3d3; border-radius: 0.5em; padding: 1em; text-align: center; }

/* 설문영역 */
.question {width: 20%; margin: 3% auto;}
.q_select {width: 100%; display: flex; gap: 2%;}
.q_select label {width: 49%;}
.q_select label img {width: 100%;}

.form .submit input[type="image"] {width: 100%;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto; color: #fff;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {margin-top: 2%; margin: 5% auto; color: #fff;}

/* 고정버튼 */
.fixed {position: sticky; z-index: 9; bottom: 20vw; right: 27.5vw; cursor: pointer; width: 8vw; float: right; margin-right: 2%;}

@media screen and (max-width: 480px){
    #topSlide .swiper-button-prev {left: 81%;}
    #bottomSlide .swiper-wrapper {padding-top: 0.5em;}
    #bottomSlide .swiper-button-prev {left: 81%;}
    .txt {width: 50%;}
    .formGroup .user_info input {padding: 0.5em;}

    .fixed {width: 20vw; bottom: 150vw;
    right: 5.5vw;}
}

</style>

<!-- swiper -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- swiper end -->

<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png"></div>
    </div>

    <!-- Swiper -->
    <div class="top_bg">
        <div class="swiper mySwiper" id="topSlide">
            <div class="img-area title"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_03.png"></div>
            <div class="swiper-wrapper">
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
            </div>
            <div class="swiper-button-next"></div>
            <div class="swiper-button-prev"></div>
        </div>
    </div>
    <!-- Swiper -->
    <div class="bottom_bg">
        <div class="swiper mySwiper" id="bottomSlide">
            <div class="img-area title"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_04.png"></div>
            <div class="swiper-wrapper">
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_04.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_05.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_06.png"></div>
            </div>
            <div class="swiper-button-next"></div>
            <div class="swiper-button-prev"></div>
        </div>
    </div>

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.png"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.jpg"></div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
        <div class="form_inner">
            <div class="img-area txt"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
			<div class="formGroup">
                <div class="user_info name">
                    <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름">
                </div>
                <div class="user_info phone">
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
                </div>
			</div>

            <div class="question_box">
                <div class="question img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.png"></div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="유"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                    <label><input type="radio" name="tadd1" value="무"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                </div>
            </div>

            <div class="agBox">
                <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label><a href="#" class="btn-agreement">[자세히 보기]</a>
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

            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
        
            <div class="description">
                <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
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
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div> -->
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.png"></div>
    </div>

    <div class="img-area fixed db_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/floting.png"></div>

</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    // topSlide
    var swiper = new Swiper("#topSlide", {
        slidesPerView: 1,
        navigation: {
            nextEl: ".swiper-button-next",
            prevEl: ".swiper-button-prev",
        },
    });

    // bottomSlide
    var swiper = new Swiper("#bottomSlide", {
        slidesPerView: 1,
        navigation: {
            nextEl: ".swiper-button-next",
            prevEl: ".swiper-button-prev",
        },
    });

    //설문 클릭시 이미지 on/off
    $('input[name*="tadd"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    //db단으로 이동 클릭 이벤트
    $('.db_btn').on('click', function () {
        const formOffset = $('.form_inner').offset().top;

        $('html, body').animate({
            scrollTop: formOffset
        }, 500);
    });

$(window).on('scroll', function () {
    const scrollTop = $(window).scrollTop();
    const formTop = $('.form_inner').offset().top;
    const fixedHeight = $('.fixed').outerHeight();
    const stopPoint = formTop - fixedHeight;

    const isMobile = window.innerWidth <= 480;

    if (scrollTop >= stopPoint) {
        $('.fixed').css({
            position: 'absolute',
            top: stopPoint + 150 + 'px',
            bottom: 'auto',
            right: isMobile ? '5vw' : '0'
        });
    } else {
        $('.fixed').css({
            position: 'fixed',
            top: 'auto',
            bottom: isMobile ? '125vw' : '20vw',
            right: isMobile ? '5vw' : '27.5vw'
        });
    }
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
			// ,'age': '나이'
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