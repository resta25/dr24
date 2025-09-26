<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
#wrap {background: transparent;}
.form {}

/* 슬라이드 영역 */
.top_slide_box {position: relative;}
#top_slide {position: absolute; top: 58%; left: 26%; transform: translateX(-50%); width: 35%; z-index: -1;}
#top_slide .swiper-wrapper .swiper-slide.slide img {width: 100%;}


/* db영역 */
.formGroup {background: #f3f3f3; padding: 5.4% 9.3%;}
.formGroup .db-box{display: flex; flex-wrap: wrap; align-items: center; column-gap: 6px; row-gap: 29px; margin: 0 auto; }
.formGroup .db-box .db-item {width: calc((100% - 6px) / 2);}
.formGroup .db-box .db-item label {display: block; font-size: 185%; line-height: 1; margin-bottom: 9px; font-weight: 800; letter-spacing: -1.5px; color: #111233;}
.formGroup .db-box input{height: 57px; padding: 0 3%; font-size: 130%; border-radius: 10px; border: solid 2px #111233; background-color: #fff;}
.formGroup .db-box .db-item:nth-of-type(3){width: 100%;}
.formGroup .db-box input::placeholder{color: #aaa;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 5.4% auto 7px;}

.form .submit-box {background: #111233; padding: 5% 0;}
.form .submit {display: flex; width: 80%; gap: 2%; justify-content: center; margin: 0 auto;}
.form .submit input[type="image"] {width: 50%;}

.form .description {color: #fff;}

@media screen and (max-width: 500px){
	.formGroup .db-box .db-item label {font-size: 150%;}
	.formGroup .db-box input::placeholder {font-size: 90%;}
    .formGroup .db-box input {height: 47px;}
}

@media screen and (max-width: 430px){
    .formGroup .db-box input {font-size: 1.25em;}
}

@media screen and (max-width: 395px){
}
</style>

<!-- swiper -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- swiper -->
<div id="wrap">
    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    </div>
    
    <div class="slide_container">
        <div class="top_slide_box">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_3.png"></div>
            <div class="swiper" id="top_slide">
                <div class="swiper-wrapper">
                    <div class="swiper-slide slide slide1"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.jpg"></div>
                    <div class="swiper-slide slide slide2"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.jpg"></div>
                    <div class="swiper-slide slide slide3"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.jpg"></div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
            
        <div class="form_inner">

            <div class="formGroup">
                <div class="db-box">
					<span class="db-item">
						<label>이름</label>
						<input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름" />
					</span>
					<span class="db-item">
						<label>나이</label>
						 <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이" />
					</span>
					<span class="db-item">
						<label>전화번호</label>
						<input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호" />
					</span>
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
            </div>
            <div class="submit-box">
                <div class="submit">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
                </div>
                <div class="description">
                    <p id="event-period">이벤트 기간 :<?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 :  ${resVo.target}</span>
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

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// let checkedValues;
		// checkedValues = $('#' + formId + ' input[name="tadd1[]"]:checked').map(function() {
		// 	return $(this).val();
		// }).get();
		
		// if (!checkedValues.length >= 1) {
		// 	alert("설문1 항목을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add1']").value = checkedValues;
		// }

		// let checkedValues2;
		// checkedValues2 = $('#' + formId + ' input[name="tadd2[]"]:checked').map(function() {
		// 	return $(this).val();
		// }).get();
		
		// if (!checkedValues2.length >= 1) {
		// 	alert("설문2 항목을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add2']").value = checkedValues2;
		// }
		
		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			// ,'add1': '설문'
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'add4': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>