<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

/* 공통영역 */
body{background: #1a1a1a;}
#wrap {overflow: hidden; max-width: 600px; height: 100vh; background: url("//static.resta.co.kr/event/v_${eventSeq}/bg_01.jpg")no-repeat top ;}
.hide{display:none;}
.mb5 {margin-bottom: 5% !important;}

.form {position: absolute; top: 10%; left: 50%; transform: translateX(-50%); background: none; width: 85%; margin: 0 auto;}
.form .submit {width: 80%; margin: 5% auto 0; cursor: pointer;}
.form .next_btn {width: 35%; margin: 0 auto; cursor: pointer;}
.form .question_box .question {font-size: 220%; text-align: center; display: flex; flex-direction: column; padding-bottom: 5%;}
.form .question_box .question .num {color: #247af3; font-weight: 700;}
.form .question_box .question .q_txt .page-num{ font-size: 50%;}
.form .q_select {display: flex; flex-flow: column; align-items: center; justify-content: space-between;padding: 0 7% 10%;}
.form .q_select label {width: 100%; cursor: pointer;}
.form .q_select label:not(:last-child) {margin-bottom: 2%;}
.form .q_select label img {width: 100%;}

/* 첫번째 페이지 */
.form .section01 .img-area:nth-child(2) {padding: 0 5%;}
.form .section01 .active01 {width: 80%; margin: 0 auto 5%;}
.form .notice_txt {text-align: center; padding: 5% 0%; line-height: 1.2; font-family: 'noto sans kr'; font-weight: 400; }
.form .count_box {background: url("//static.resta.co.kr/event/v_${eventSeq}/img_people.png") no-repeat left;
background-size: 2rem; width: max-content; padding-left: 7%; margin: 10% auto 0; text-align: center; font-size: 120%;}
.form .count_box #eventCnt {color: #ff3c00;}
.form .btn-agreement {font-weight: 400;}

/* 두번째 페이지 */
.form .section02 .img-area:nth-child(1) {width: 50%; margin: 0 auto 5%;}
.form .section02 .video_container {padding: 0 25% 3%;}
.form .section02 #location {width: 100%; margin: 0 auto;}

/* 마지막 페이지 개별 */
.form .section05 .question {padding: 0 5% 5%;}
.input_row {display: flex; align-items: center;}
.input_row:nth-child(1) {margin-bottom: 2%;} 
.input_row .title {font-size: 120%; width: 30%; font-weight: 700;}
.input_row:nth-of-type(2) .title {width: 40%;}
.input_row .title::before {content: '*'; display: inline-block; color: #ff3c00;}
.form .inp { font-size: 120%; background: #fff; border: 1px solid #ddd; padding: 1em 0 1em 2em; border-radius: 0.5em;}

.phone-box {display: flex; align-items: center; gap: 2%;}
.form .phone-box input {width: calc(100% / 3); text-align: center; padding: 1em 0;}
.form .phone-box input[name="phone_01"] {background: none; border: none; font-weight: 700; width: 18%;}
.form .phone-box input[name="phone_02"] {}
.form .phone-box input[name="phone_03"] {}


.form .agBox {color: #fff; font-size: 90%; margin: 5% auto;}
.form .description {margin-top: 5%;}
.form .description p,
.form .description span {font-size: 80%;}
.form input[type="checkbox"] + span:after {border-color: #fff;}
.form .submit input[type="image"] {width: 100%;}

.form .section04 .question_box .question {font-size: 160%; line-height: 1.2;}
.form .section04 .question_box .question .num {font-size: 150%;}
.form .section04 .question_box .question .q_txt {line-height: 1.2;}
.form .section04 .question_box .question .q_txt .page-num {font-size: 65%;}

/* 하단 footer notice */
.container {position: fixed; bottom: 0; max-width:600px;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 90%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 4% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

.subscribe {display: none;}

@media screen and (max-width: 430px){
    .form .count_box {padding-left: 2.5rem;}
    .input_row .title {width: 40%;}
    .input_row:nth-of-type(2) .title {width: 60%;}
    .form .question_box .question {font-size: 200%;}
    .form .section04 .question_box .question {font-size: 140%;}
    .input_row .title {font-size: 130%;}
    .form .submit {width: 55%;}
}

@media screen and (max-width: 395px){
    .form {width: 90%;}
    .form .question_box .question {font-size: 180%;}
}

</style>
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
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <section class="section01">
            <div class="img-area active01"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
            <div class="img-area active02"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
            <div class="notice_txt active03">* 해당 이벤트는 조기 마감 될 수 있습니다.<br>* 혜택 제공을 위한 <a href="#" class="btn-agreement">개인정보 수집 및 이용</a>에 동의해 주세요.</div>
            <div class="img-area next_btn active04" onclick="setTimeout(show2pg, 100)">
                <input name="agBox" type="checkbox" checked value="Y"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_00.png">
            </div>
            <div class="count_box active05"><span id="eventCnt"></span>명이 참여했습니다</div>
        </section>

        <section class="section02 hide">
            <div class="question_box">
                <div class="question">
                    <span class="num">01</span>
                    <span class="q_txt"><b>고민 부위를 선택</b>해주세요 <span class="page-num">(1/3)</span></span>
                </div>
                <div class="q_select">
                    <label>
                        <input type="radio" name="tadd1" value="이마/헤어라인" ><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png">
                    </label>
                    <label>
                        <input type="radio" name="tadd1" value="정수리" ><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png">
                    </label>
                    <label>
                        <input type="radio" name="tadd1" value="가르마" ><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png">
                    </label>
                    <label>
                        <input type="radio" name="tadd1" value="기타" ><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_04.png">
                    </label>
                </div>
            </div>
            <div class="img-area next_btn" onclick="pageFucAdd1()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
        </section>

        <section class="section03 hide">
            <div class="question_box">
                <div class="question">
                    <span class="num">02</span>
                    <span class="q_txt"><b>본인의 나이를 선택</b>해주세요 <span class="page-num">(2/3)</span></span>
                </div>
                <div class="q_select">
                    <label>
                        <input type="radio" name="tadd2" value="20대" ><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png">
                    </label>
                    <label>
                        <input type="radio" name="tadd2" value="30대" ><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png">
                    </label>
                    <label>
                        <input type="radio" name="tadd2" value="40대" ><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_07.png">
                    </label>
                    <label>
                        <input type="radio" name="tadd2" value="50대 이상" ><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_08.png">
                    </label>
                </div>
            </div>
            <div class="img-area next_btn" onclick="pageFucAdd2()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
        </section>

        <section class="section04 hide">
            <div class="question_box">
                <div class="question">
                    <span class="num">03</span>
                    <span class="q_txt"><b>참여자의 개인정보를 이벤트 혜택 제공 외<br>어떠한 목적으로도 사용하지 않습니다.</b><span class="page-num">(3/3)</span></span>
                </div>

                <div class="input_box">
                    <div class="input_row">
                        <span class="title">이름</span>
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="홍길동">
                    </div>
                    <div class="input_row">
                        <span class="title">전화번호</span>
                        <span class="phone-box">
                            <input type="tel" name="phone_01" class="inp" readonly required="" autocomplete="off" maxlength="3" value="010">
                            <span class="hyphen">ㅡ</span>
                            <input type="tel" name="phone_02" class="inp" required="" autocomplete="off" maxlength="4">
                            <span class="hyphen">ㅡ</span>
                            <input type="tel" name="phone_03" class="inp" required="" autocomplete="off" maxlength="4">
                        </span>
                        <!-- <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="혜택 안내 받을 연락처"> -->
                    </div>
                </div>
                
                <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_03.png"></div>

                <div class="description">
                    <p id="event-period"></p>
                    <span class="target">대상 : ${resVo.target}</span>
                </div>
            </div>
        </section>
            <input type="hidden" id="branch" 		name="branch" value="${resVo.branch}"/>
			<input type="hidden" id="eventSeq" 		name="eventSeq" value="${resVo.eventSeq}"/>
			<input type="hidden" id="site" 			name="site" value="${site}"/>
			<input type="hidden" id="media" 		name="media" value="${media}"/>
			<input type="hidden" id="interlock" 	name="interlock" value="${resVo.interlock}"/>
			<input type="hidden" id="checkAgeMin" 	name="checkAgeMin" value="${resVo.checkAgeMin}"/>
			<input type="hidden" id="checkAgeMax" 	name="checkAgeMax" value="${resVo.checkAgeMax}"/>
			<input type="hidden" id="checkGender" 	name="checkGender" value="${resVo.checkGender}"/>
			<input type="hidden" id="phone" 		name="phone" value=""/>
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
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
        eventCount(`${eventSeq}`);
    });


    // 개인정보처리방침 모달창 
    $('.btn-agreement').click(function(){
        $('.overlay').fadeIn();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').click(function(){
        $('.overlay').fadeOut();
        $('.agreeModalBox').fadeOut();
    });

    //설문 on/off
    $('input[name*="tadd"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // 첫번째 페이지
    function show1pg(){    
        const animation01 = gsap.timeline();
        animation01.from('.section01 .active01', { y: +50, delay: 0.2, opacity: 0, ease: "power1.out"},0);
        animation01.from('.section01 .active02', { y: +50, delay: 0.4, opacity: 0, ease: "power1.out"},0);
        animation01.from('.section01 .active03', { y: +50, delay: 0.6, opacity: 0, ease: "power1.out"},0);
        animation01.from('.section01 .active04', { y: +50, delay: 0.8, opacity: 0, ease: "power1.out"},0);
        animation01.from('.section01 .active05', { y: +50, delay: 1.0, opacity: 0, ease: "power1.out"},0);
    }
    show1pg();

    // 두번째 페이지 
    function show2pg() {
        const animation02 = gsap.timeline();
        animation02.to('.section01', { y: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation02.to('.section01', { display: 'none' });
        animation02.to('.section02', { display: 'block', duration: 0.1 });
        animation02.from('.section02 .question ', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
        animation02.from('.section02 .q_select', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
        animation02.from('.section02 .next_btn', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out" });
    }
    //세번째 페이지
    function show3pg() {
        const animation03 = gsap.timeline();
        animation03.to('.section02', {y: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"});
        animation03.to('.section02', { display: 'none' });
        animation03.to('.section03', { display: 'block', duration: 0.1 });
        animation03.from('.section03 .question', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
        animation03.from('.section03 .q_select', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
        animation03.from('.section03 .next_btn', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
    }

    //마지막 페이지
    function show4pg() {
        const animation04 = gsap.timeline();
        animation04.to('.section03', { y: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
        animation04.to('.section03', { display: 'none' });
        animation04.to('.section04', { display: 'block', duration: 0.1 });
        animation04.from('.section04 .question', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
        animation04.from('.section04 .input_box', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
        animation04.from('.section04 .submit', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
        animation04.from('.section04 .description', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
    }

    // 마지막 페이지
    // function show5pg(){
    //     const animation05 = gsap.timeline();
    //     animation05.to('.section04', { y: -100, opacity: 0, delay: 0.2, duration: 0.3, ease: "power1.out"}, 0);
    //     animation05.to('.section04', { display: 'none' });
    //     animation05.to('.section05', { display: 'block', duration: 0.1 });
    //     animation05.from('.section05 .question', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
    //     animation05.from('.section05 .input_box', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
    //     animation05.from('.section05 .agBox', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
    //     animation05.from('.section05 .submit', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
    //     animation05.from('.section05 .description', { y: +50, opacity: 0, duration: 0.3, ease: "power1.out"});
    // }

	function pageFucAdd1() {
        if($('input[name="tadd1"]').is(':checked')) {
                setTimeout(function(){
                    show3pg()
                },100)
        } else {
            alert('설문을 체크해 주세요.');
        }
	}

	function pageFucAdd2() {
        if($('input[name="tadd2"]').is(':checked')) {
            setTimeout(function(){
                show4pg()
            },100)
        } else {
            alert('설문을 체크해 주세요.');
        }
	}
    
    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		if (!selectedRadio2) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		}

		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
        let selectedRadio3 = procForm.querySelector(`input[name="name"]`).value;
        if (!selectedRadio3) {
            if (event) event.preventDefault();
            alert("이름을 입력해 주세요.");
            $('input[name="name"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='name']").value = selectedRadio3;
        }

        let p1 = $('input[name="phone_01"]').val().trim();
        let p2 = $('input[name="phone_02"]').val().trim();
        let p3 = $('input[name="phone_03"]').val().trim();
        let fullPhone = p1 + p2 + p3;

        if (fullPhone.length !== 11 || !/^\d{11}$/.test(fullPhone)) {
            alert("연락처를 입력해주세요.");
            $('input[name="phone_02"]').focus(); // 포커스는 첫 입력란으로
            return false;
        } else {
            procForm.querySelector("input[name='phone']").value = fullPhone;
            console.log(fullPhone)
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