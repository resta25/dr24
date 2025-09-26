<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {background: #fff;}

/* 비디오 영역 */
.video_container {position: relative;}
.video_container video {position: absolute; top: 2.6%; left: 50%; transform: translateX(-50%); width: 92.91%;}

/* 슬라이드 영역 */
.top_slide_box {position: relative;}
#top_slide {position: absolute; top: 38%; left: 50%; transform: translateX(-50%); width: 90%;}
#top_slide .swiper-wrapper .swiper-slide.slide img {width: 100%;}

.bottom_slide_box {position: relative;}
#bottom_slide {position: absolute; top: 28%; left: 50%; transform: translateX(-50%); width: 90%;}
#bottom_slide .swiper-wrapper .swiper-slide.slide img {width: 100%;}

/* 설문영역 */
.form_inner {padding: 5%; padding-bottom: 0;}
.form_inner .question_box {margin-bottom: 5%;}
.form_inner .question_box .question{width: 80%; margin: 0 auto 3%;}
.form_inner .question_box .question img{width: 100%;}
.form_inner .question_box .q_select {display: flex; flex-flow: row wrap; align-items: center; justify-content: center; gap: 1%;}
.form_inner .question_box .q_select label {width: 12%;}
.form_inner .question_box .q_select label:nth-child(4) {width: 14%;}
.form_inner .question_box .q_select label:nth-child(5) {width: 17%;}
.form_inner .question_box .q_select label:nth-child(6) {width: 14%;}

.form_inner .question_box:nth-child(2) .q_select label {width: 13%; margin-bottom: 1%;}
.form_inner .question_box:nth-child(2) .q_select label:nth-child(6) {width: 33%;}
.form_inner .question_box .q_select label img {width: 100%;}

/* db영역 */
.formGroup {}
.formGroup .db-box{}
.formGroup .db-box .user-info{display: flex; align-items: center; border: 1px solid #ffe7ec; padding: 2%; border-radius: 0.5em; margin-bottom: 2%;}
.formGroup .db-box .user-info.active { border: 2px solid #f85e78; }
.formGroup .db-box .user-info .title{width: 15%; margin-right: 2%;}
.formGroup .db-box .user-info .title img{width: 100%;}
.formGroup .db-box .user-info input{font-size: 1.2em;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}

.form .submit {display: flex; width: 100%; gap: 2%;}
.form .submit input[type="image"] {width: 50%;}

@media screen and (max-width: 430px){
    .formGroup .db-box .user-info .title {width: 25%;}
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
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
        <video id="location" playsinline autoplay loop muted src="//static.resta.co.kr/event/v_${eventSeq}/video.mp4" type="video/mp4"></video>
        <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
    </div>
    <div class="slide_container">
        <div class="top_slide_box">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
            <div class="swiper" id="top_slide">
                <div class="swiper-wrapper">
                    <div class="swiper-slide slide slide1"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                    <div class="swiper-slide slide slide2"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                    <div class="swiper-slide slide slide3"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
                </div>
            </div>
        </div>

        <div class="bottom_slide_box">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
            <div class="swiper" id="bottom_slide">
                <div class="swiper-wrapper">
                    <div class="swiper-slide slide slide1"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_04.png"></div>
                    <div class="swiper-slide slide slide2"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_05.png"></div>
                    <div class="swiper-slide slide slide3"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_06.png"></div>
                    <div class="swiper-slide slide slide3"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_07.png"></div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
            
        <div class="form_inner">
            <div class="question_container">
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                    <div class="q_select">
                        <label><input type="checkbox" name="tadd1[]" value="모양"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="크기"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="촉감"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="비대칭"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_04.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="구형구축"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="부작용"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
                        <label><input type="checkbox" name="tadd1[]" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_07.png"></label>
                    </div>
                </div>
    
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
                    <div class="q_select">
                        <label><input type="checkbox" name="tadd2[]" value="모양"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_08.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="크기"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_09.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="비용"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_10.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="통증"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_11.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="흉터"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_12.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="수술 후 애프터 케어"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_13.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="마취"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_14.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_15.png"></label>
                    </div>
                </div>
            </div>

            <div class="formGroup">
                <div class="db-box">
                    <div class="user-info user-name">
                        <span class="title"><img src="//static.resta.co.kr/event/v_${eventSeq}/name_01.png"></span>
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off">
                    </div>
                    <div class="user-info user-age">
                        <span class="title"><img src="//static.resta.co.kr/event/v_${eventSeq}/age_01.png"></span>
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" >
                    </div>
                    <div class="user-info user-phone">
                        <span class="title"><img src="//static.resta.co.kr/event/v_${eventSeq}/number_01.png"></span>
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11">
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
                <div class="submit">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
                </div>
                <div class="description">
                    <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                    <div class="ad_txt">안심하세요!  본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 : ${resVo.target}</span>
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
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
	})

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

	const bottom_swiper = new Swiper("#bottom_slide", {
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

    // 설문이미지 Click bind
	$('input[name="tadd1[]"]').bind('click', function(){		
		var src = $(this.parentNode).children('img').attr('src');
        if(src.indexOf('_off')>-1){
            $(this.parentNode).children('img').attr('src', src.replace('_off', '_on'));
        }else if(src.indexOf('_on')>-1){
            $(this.parentNode).children('img').attr('src', src.replace('_on', '_off'));
        }
        displayChecked();
	});

	$('input[name="tadd2[]"]').bind('click', function(){		
		var src = $(this.parentNode).children('img').attr('src');
        if(src.indexOf('_off')>-1){
            $(this.parentNode).children('img').attr('src', src.replace('_off', '_on'));
        }else if(src.indexOf('_on')>-1){
            $(this.parentNode).children('img').attr('src', src.replace('_on', '_off'));
        }
        displayChecked2();
	});

    let checkedValues = [];
    // 선택 값 출력
        function displayChecked() {
        $('input[name="tadd1[]"]').on('change', function() {
        // 선택된 체크박스들의 value 값 배열로 가져오기
            checkedValues = $('input[name="tadd1[]"]:checked').map(function() {
                return $(this).val();
            }).get();
        });
    }

    let checkedValues2 = [];
    // 선택 값 출력
        function displayChecked2() {
        $('input[name="tadd2[]"]').on('change', function() {
        // 선택된 체크박스들의 value 값 배열로 가져오기
            checkedValues2 = $('input[name="tadd2[]"]:checked').map(function() {
                return $(this).val();
            }).get();
        });
    }

    // input css
    $(document).ready(function() {
        $('.user-info .inp').on('focus input', function() {
            $('.user-info').removeClass('active'); // 다른 항목의 강조 제거
            $(this).parents('.user-info').addClass('active'); // 현재 항목 강조
        });

        $('.user-info .inp').on('blur', function() {
            // 입력이 비어있으면 강조 제거
            if ($(this).val().trim() === '') {
                $(this).parents('.user-info').removeClass('active');
            }
        });
    });

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		let checkedValues;
		checkedValues = $('#' + formId + ' input[name="tadd1[]"]:checked').map(function() {
			return $(this).val();
		}).get();
		
		if (!checkedValues.length >= 1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = checkedValues;
		}

		let checkedValues2;
		checkedValues2 = $('#' + formId + ' input[name="tadd2[]"]:checked').map(function() {
			return $(this).val();
		}).get();
		
		if (!checkedValues2.length >= 1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = checkedValues2;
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