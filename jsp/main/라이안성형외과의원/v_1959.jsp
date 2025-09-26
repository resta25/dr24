<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

#wrap {background: #d0e5f8; overflow: hidden;}

/* 슬라이드 영역 */
.slide_container {position: relative;}
.slide_box { text-align: center; position: absolute; top: 30%; left: 50%; transform: translateX(-50%); width: 100%;}
#top_slide {height: 400px; display: flex; align-items: center; overflow: visible;}
#top_slide .swiper-wrapper { transition-timing-function: ease;}
#top_slide .swiper-wrapper .swiper-slide {width: auto; flex-shrink: 0;}
#top_slide .swiper-slide-active {transform: scale(1.2)}
#top_slide .swiper-wrapper .swiper-slide img {width: 100%; height: 100%;}

/* form inner 영역 */
.form {position: relative;}
.form_inner {}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {background: #d0e5f8; padding: 5%; padding-bottom: 0;}
.formGroup .user_info {display: flex; flex-flow: column; background: #fff; border-radius: 0.5rem; width: 60%; margin: 0 auto;}
.formGroup .user_info:not(:last-child) {margin-bottom: 1.5%;}
.formGroup .user_info .legend {padding: 2%; font-weight: 700; font-size: 110%;}
.formGroup .user_info input {padding: 2%; padding-top: 0; font-size: 110%; background: #f0f0f0; border-radius: 0.8rem; border: solid 0.5px #000;
padding: 3% 0; text-align: center;  font-size: 150%;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}

/* 비용 결과 영역 */
.result_container {position: relative; margin: 3% 0;}
#result {font-size: 150%; position: absolute; bottom: 38%; left: 10%;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {margin-bottom: 5%;}
.form .description p {}
.form .description .ad_txt {}
.form .description span {}

/* 신청자현황 영역 */
.container_bottom {padding: 0 5%;}
.subscribe {padding: 0;}
.subscribe .content {font-size: 1.2em; display: flex; gap: 2%; justify-content: space-between; border-bottom: none; padding: 2% 5%;}
.subscribe .content div {letter-spacing: -1px; color: #333;}
.subscribe .content .time {color: #1975ff;}
.count_txt {position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); font-size: 2rem; width: max-content; color: #333; font-weight: 600;}
#count {color: #1975ff;}
.line {position: relative;}
.line::after {display: inline-block; content: ''; width: 100%; height: 1.2rem; background: #84fff2; position: absolute; bottom: 0; left: 50%; transform: translateX(-50%); z-index: -1;}
.subscribe .btn_moreSubscribe {background: #fff; border: 1px solid #ddd; color: #333; font-size: 1rem; padding: 1.5rem 0;
background: url("//static.resta.co.kr/event/v_${eventSeq}/icon_01.png") no-repeat; background-position: left; background-position: center;
background-position-x: 35%; background-size: 2.5%;}

.subscribe_txt {padding: 0 4.5%;}
.pointColor {color: #1975ff;}

.form .submit {width: 80%; margin: 0 auto; padding-bottom: 5%;}


/* 설문영역 */
.question_container {position: absolute; top: 15%; left: 50%; transform: translateX(-50%); width: 80%;}
.question_box {background: #fff; border-radius: 0.8em; padding: 5%;}
.question_box:nth-child(1) {margin-bottom: 5%;}
.question {width: 100%; margin: 0 auto;}
.question img {width: 100%;}
.q_select {display: flex; flex-flow: row wrap; justify-content: center; width: 95%; margin: 5% auto 0;}
.q_select label:not(:nth-child(5)),
.q_select label:not(:last-child) {margin-right: 3%;}
.q_select label span {font-size: 1.8em;}
.form input[type="radio"] + span:before {border-radius: 0;}

/* db영역 */
.db-box { display: grid; grid-template-columns: 1fr 1fr; margin: 5% 0;}
.user-name { grid-column: span 2;}

.user-info { display: flex; flex-direction: column; }
.user-info .inp { padding: 1.2em 0; font-size: 1.2em; border: 1px solid #a2b6c7; border-radius: 1.2em; text-align: center; background: #fff; }
.user-info .inp::placeholder {color:#747474;}
.user-info.user-name .inp {border-bottom-left-radius: 0; border-bottom-right-radius: 0;}
.user-info.user-age .inp {border-top: 0; border-right: 0; border-top-right-radius: 0; border-top-left-radius: 0; border-bottom-right-radius: 0;}
.user-info.user-phone .inp {border-top: 0; border-top-left-radius: 0; border-top-right-radius: 0; border-bottom-left-radius: 0;}

.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}

.form .submit {display: flex; width: 100%;}
.form .submit input[type="image"] {width: 50%;}


@media screen and (max-width: 430px){
    #top_slide{height: 200px;}
    .slide_box {top: 30%;}
    .q_select label span {font-size: 1.2em;}
    .question_container {top: 12%;}
}

@media screen and (max-width: 395px){
    .slide_box {top: 25%;}
}
</style>

<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>

<div id="wrap">
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    <div class="slide_container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
        <div class="slide_box">
            <div class="swiper" id="top_slide">
                <div class="swiper-wrapper">
                    <div class="swiper-slide slide slide1"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                    <div class="swiper-slide slide slide2"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                    <div class="swiper-slide slide slide3"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
                    <div class="swiper-slide slide slide1"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                    <div class="swiper-slide slide slide2"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                    <div class="swiper-slide slide slide3"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
            
        <div class="form_inner">
            <div class="question_container">
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="모양"><span>모양</span></label>
                        <label><input type="radio" name="tadd1" value="크기"><span>크기</span></label>
                        <label><input type="radio" name="tadd1" value="촉감"><span>촉감</span></label>
                        <label><input type="radio" name="tadd1" value="비대칭"><span>비대칭</span></label>
                        <label><input type="radio" name="tadd1" value="구형구축"><span>구형구축</span></label>
                        <label><input type="radio" name="tadd1" value="부작용"><span>부작용</span></label>
                        <label><input type="radio" name="tadd1" value="기타"><span>기타</span></label>
                    </div>
                </div>
    
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd2" value="크기"><span>크기</span></label>
                        <label><input type="radio" name="tadd2" value="모양"><span>모양</span></label>
                        <label><input type="radio" name="tadd2" value="비용"><span>비용</span></label>
                        <label><input type="radio" name="tadd2" value="통증"><span>통증</span></label>
                        <label><input type="radio" name="tadd2" value="흉터"><span>흉터</span></label>
                        <label><input type="radio" name="tadd2" value="수술 후 애프터 케어"><span>수술 후 애프터 케어</span></label>
                        <label><input type="radio" name="tadd2" value="마취"><span>마취</span></label>
                        <label><input type="radio" name="tadd2" value="기타"><span>기타</span></label>
                    </div>
                </div>
            </div>

            <div class="formGroup">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png"></div>
                <div class="db-box">
                    <div class="user-info user-name">
                        <!-- <span class="title">이름</span> -->
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름을 입력해주세요.">
                    </div>
                    <div class="user-info user-age">
                        <!-- <span class="title">나이</span> -->
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이를 입력해주세요.">
                    </div>
                    <div class="user-info user-phone">
                        <!-- <span class="title">연락처</span> -->
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요.">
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
        slidesPerView: 1.5,
        spaceBetween: 70,
        centeredSlides: true,
        speed: 700, // 슬라이드 전환 속도 (밀리초)
		initialSlide: 1,
		autoHeight: true,
		autoplay: {
		delay: 2000,
		disableOnInteraction: false,
		},
		loop:true,

        breakpoints: {
            0: {
        spaceBetween: 50, // 0 ~ 430px
        },
        431: {
            spaceBetween: 70, // 431px 이상
        }
    }
	})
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
		
		let selectedRadio2 = procForm.querySelector('input[name="tadd2"]:checked');
		if (!selectedRadio2) {
			alert("설문 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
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