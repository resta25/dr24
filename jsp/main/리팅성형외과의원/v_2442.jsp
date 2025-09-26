<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

.page:not(#page-1){display:none;}
#wrap {max-width: 600px; height: 100vh; overflow: hidden; font-family: 'Pretendard', sans-serif;}
#wrap .form {position: relative; height: 100%; background-color: #fdeff4; display: flex ; flex-direction: column;}
#wrap .formContents {height: 100%; display: flex; flex-direction: column;}
#form-1 {display: flex ; flex-direction: column; flex-grow: 1;}
.page {display: flex; flex-direction: column; flex-grow: 1;}
.pointColor{color: #791a3b;}
.mark {color: #ff0000;}
.page-inner {padding: 7% 3% 0; position: relative; }
.full-height {height: calc(var(--vh, 1vh) * 100); }
.next_btn {width: 90%; margin: 0 auto;}
/* #page-2 .page-inner {height: 43vh;}
#page-3 .page-inner {height: 43vh;}
#page-4 .page-inner {height: 43vh;} */

/* 텍스트 영역 */
.txt-header {font-size: 1.9rem; letter-spacing: -1px; text-align: center;}
.txt-area {font-size: 1.5rem; width: max-content; margin: 0 auto; padding: 2rem 0;}

/* 설문영역 */
.question {font-size: 1.9rem; text-align: center;}
.q_select {display: flex; flex-direction: column; width: max-content; margin: 0 auto; padding: 1rem 0 1.5rem;}
.q_select label {margin-bottom: 0.5rem;}
.form input[type="radio"] + span {padding: 0 4px 0px 34px; display: block; font-size: 1.5rem; margin: 0;}
.form input[type="radio"] + span:before {width: 25px; height: 25px; border-radius: 6px; border-color: #e1c7d1; box-sizing: border-box;}
.form input[type="radio"]:checked + span:before {width: 25px; height: 25px; border-radius: 6px; border: solid 2px #791a3b; background-image: linear-gradient(to top, #f94584, #791a3b);}
.form input[type="radio"] + span:after {border-color: #fff; width: 12px; height: 10px; left: 7px; margin-top: -3px;}
.form input[type="radio"]:hover + span:before {border-color: #e1c7d1;}

/* 이름, 연락처 입력칸 */
.user_box {padding: 2rem 2rem 3rem;}
.user_info {margin-bottom: 1rem;}
.user_info .legend {display: inline-block; font-size: 1.4rem; padding-bottom: 0.5rem; font-weight: 500;}
.form .user_info input {font-size: 1.4rem; border-bottom: 1px solid #e1c7d1;}
.form .user_info input::placeholder {color: #e1c7d1;}

/* 개인정보 처리방침 영역 */
.form .agBox {font-size: 1rem; line-height: 1.2; color: #5c3241;}
.form .agBox a {font-weight: normal;}
.form .agBox span {font-size: 3.1rem; font-weight: 800;}


/* 안심문구, 대상, 이벤트기간 */
.form .description .ad_txt {padding: 1rem 0; font-size: 1rem; line-height: 1.4;}
.form .description.bottom {width: 100%; padding: 1rem 0;}
.form .description p,
.form .description span {font-weight: normal; font-size: 0.9rem; padding: 0; margin: 0;}

/* 동의, 미동의 버튼 */
.paging {display: flex; align-items: center; justify-content: center; gap: 0.5rem;}

.form .submit {padding: 0; width: 90%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 65%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (max-width: 640px){
}
@media screen and (max-width: 430px){
    .form .agBox {font-size: 0.7rem;}
    .form .agBox span {font-size: 2.1rem;}
    .form .description.bottom,
    .form .description .ad_txt {padding: 1rem 0; font-size: 0.7rem;}
    .form .description p, .form .description span {font-size: 0.7rem;}

    .question,
    .txt-header {font-size: 1.4rem;}
    .txt-area { font-size: 1.2rem; } 
    .form input[type="radio"] + span {font-size: 1.2rem;}

    .q_select {padding: 1rem 0 1rem;}
    .user_box {padding: 2rem 2rem 2rem;}
    .user_info .legend,
    .form .user_info input {font-size: 1.2rem;}
    
}
@media screen and (max-width: 395px){
    .form .description p, .form .description span {font-size: 0.6rem;}
    .form .agBox {font-size: 0.6rem;}
    .form .description.bottom, .form .description .ad_txt {font-size: 0.6rem;}
    .question, .txt-header {font-size: 1.2rem;}
    .txt-area {font-size: 1rem;}
    .form input[type="radio"] + span {font-size: 1rem; padding: 0 4px 0px 30px;}
    .form input[type="radio"] + span:before {width: 20px; height: 20px;}
}

</style>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard.css" type="text/css"/>
<!-- //INCLUDES -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js" integrity="sha512-7eHRwcbYkK4d9g/6tD/mhkf++eoTHwpNM9woBxtPUBWm67zeAfFC+HrdoE2GanKeocly/VxeLvIqwvCdk7qScg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<!-- INCLUDES// -->
<div class="overlay"></div>
<div class="agreeModalBox">
	<div class="closeBtn">X</div>          
	<div class="newAgreement">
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
<div id="wrap">
    <div class="form full-height">
		<form id="form-1" method="POST" accept-charset="utf-8">

		<div class="formContents">
            <section class="page" id="page-1">  
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                <div class="page-inner">
                    <div class="agBox active01">
                        <a href="#" class="btn-agreement">개인정보 수집 및 이용</a>에 동의 후<br/>
                        <span>혜택 받아가세요</span>
                    </div>
                    <div class="description top active02">
                        <div class="ad_txt">* 안심하세요! 본원에서는 고객님의 소중한 개인정보를<br/>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    </div>
                    <div class="paging active03">
                        <div class="btn-agree img-area" onclick="setTimeout(show2pg, 100)">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                            <input type="hidden" name="agBox" value="Y" checked>
                        </div>
                        <div class="btn-disagree img-area" onclick="alert('미동의 선택시 혜택에 참여하실 수 없습니다')"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
                    </div>
                    <div class="description bottom active04">
                        <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                        <span>대상 : ${resVo.target}</span>
                    </div>
                </div>
            </section>

            <section class="page" id="page-2">  
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
                <div class="page-inner">
                    <div class="txt-header active01">
                        <b>“ 이런 분들이라면 <span class="pointColor">만족도 100%</span> 보장합니다 ”</b>
                    </div>
                    <div class="txt-area txt_02 active01">
                        1. <strong>얼굴에 주름</strong>이 고민이 신 분<br />
                        2. <strong>처진살</strong>로 인해서 얼굴이 커 보이는 분 <br />
                        3. <strong>피부 탄력</strong>이 고민이신 분 <br />
                        4. 10살은 <strong>어려보이는 얼굴</strong>로 돌아가고 싶은 분
                    </div>
                    
                    <div class="next_btn img-area active02" onclick="setTimeout(show3pg, 100)"><img src="//static.resta.co.kr/event/v_${eventSeq}/next.png"></div>
                </div>
            </section>

			<section class="page" id="page-3">
                <div class="img-area q_box"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
				<div class="page-inner">
                    <div class="question active01">
                        <b><span class="mark">*</span> 현재 가장 고민 중인 부위를 선택해주세요</b>
                    </div>
					<div class="q_select active02">
						<label><input type="radio" name="tadd1" value="피부 탄력"><span>1. 피부 탄력</span></label>
						<label><input type="radio" name="tadd1" value="주름"><span>2. 주름</span></label>
						<label><input type="radio" name="tadd1" value="피부 처짐"><span>3. 피부 처짐</span></label>
						<label><input type="radio" name="tadd1" value="기타"><span>4. 기타</span></label>
					</div>
                    <div class="next_btn img-area active03" onclick="pageFucAdd1()"><img src="//static.resta.co.kr/event/v_${eventSeq}/next.png"></div>
				</div>
			</section>

			<section class="page" id="page-4">
				<div class="img-area last"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
				<div class="page-inner">
					<div class="question active01">
                        <b><span class="mark">*</span> 당신의 숨겨진 아름다움을 찾아드립니다</b>
                    </div>
                    <div class="user_box active02">
                        <div class="user_info user_name">
                            <span class="legend">이름<span class="mark">*</span></span>
                            <input type="text" name="name" id="name" class="inp" required  autocomplete="off" placeholder="이름을 입력해주세요" >
                        </div>
                        <div class="user_info user_phone">
                            <span class="legend">연락처<span class="mark">*</span></span>
                            <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="01012345678 (’-’ 없이 입력해주세요)">
                        </div>
                    </div>

                    <div class="submit"><input type="image" onclick="fnForm('form-1');" class="btn_submit" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
				</div>
			</section>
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
	<div class="container bottom">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
	</div>
	</div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    function setRealHeight() {
        const realHeight = window.visualViewport?.height || window.innerHeight;
        const vh = realHeight * 0.01;
        document.documentElement.style.setProperty('--vh', `${vh}px`);
    }

    window.addEventListener('DOMContentLoaded', setRealHeight);
    window.visualViewport?.addEventListener('resize', setRealHeight);
    window.addEventListener('resize', setRealHeight);

    let isAnimating = false;
    // 첫번째 페이지
    function show1pg(){
        const animation01 = gsap.timeline();
        animation01.from('#page-1 .active01', { y: +50, delay: 0.2, opacity: 0, duration: 0.2, ease: "power1.out"},0);
        animation01.from('#page-1 .active02', { y: +50, delay: 0.4, opacity: 0, duration: 0.2, ease: "power1.out"},0);
        animation01.from('#page-1 .active03', { y: +50, delay: 0.6, opacity: 0, duration: 0.2, ease: "power1.out"},0);
        animation01.from('#page-1 .active04', { y: +50, delay: 0.8, opacity: 0, duration: 0.2, ease: "power1.out"},0);
    }
    show1pg();

    function show2pg() {
        const animation02 = gsap.timeline();
        animation02.to('#page-1', { display: 'none',duration: 0.1, });
        animation02.to('#page-2', { display: 'flex', duration: 0.1 });
        animation02.from('#page-2 .active01', { y: +50, delay: 0.2, opacity: 0, duration: 0.2, ease: "power1.out"},0);
        animation02.from('#page-2 .active02', { y: +50, delay: 0.4, opacity: 0, duration: 0.2, ease: "power1.out"},0);
    }

    function show3pg() {
        const animation03 = gsap.timeline();
        animation03.to('#page-2', { display: 'none', duration: 0.1 });
        animation03.to('#page-3', { display: 'flex', duration: 0.1 });
        animation03.from('#page-3 .active01', { y: +50, delay: 0.2, opacity: 0, duration: 0.2, ease: "power1.out"},0);
        animation03.from('#page-3 .active02', { y: +50, delay: 0.4, opacity: 0, duration: 0.2, ease: "power1.out"},0);
        animation03.from('#page-3 .active03', { y: +50, delay: 0.6, opacity: 0, duration: 0.2, ease: "power1.out"},0.2);
    }
    // 인사 페이지
    function show4pg(){
		if (isAnimating) return; // 중복 실행 방지
		isAnimating = true;
        const animation04 = gsap.timeline();
        animation04.to('#page-3', { display: 'none', duration: 0.1 });
        animation04.to('#page-4', { display: 'flex', duration: 0.1 });
        animation04.from('#page-4 .last', { y: +50, opacity: 0, duration: 0.2, ease: "power1.out"});
        animation04.from('#page-4 .active01', { y: +50,  opacity: 0, duration: 0.2, ease: "power1.out"});
        animation04.from('#page-4 .active02', { y: +50,  opacity: 0, duration: 0.2, ease: "power1.out"});
        animation04.from('#page-4 .submit', { y: +50,  opacity: 0, duration: 0.2, ease: "power1.out"});
    }

    function pageFucAdd1() {
        if($('input[name="tadd1"]').is(':checked')) {
                setTimeout(function(){
                    show4pg()
                },100)
        } else {
            alert('설문을 체크해 주세요.');
        }
	}

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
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

        /*
		let selectedRadio2 = procForm.querySelector('input[name="tage"]:checked');
		if (!selectedRadio2) {
			alert("연령대를 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='age']").value = selectedRadio2.value;
		}
        
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`).value;
		procForm.querySelector("input[name='add2']").value = selectedRadio2;
		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
		procForm.querySelector("input[name='add3']").value = selectedRadio3;
		*/
		
		// 필수값 체크 항목
		var required = {
            'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>