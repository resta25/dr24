<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
	@font-face {
	    font-family: 'Pretendard-Regular';
	    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
	    font-weight: 400;
	    font-style: normal;
	}
#wrap {font-family: "Pretendard-Regular", sans-serif; background: #fff; overflow: hidden;}

#form-1 {padding: 19px 9px 0; background-color: #333;}
.formContents {background-color: #fff; border-radius: 5px; padding: 4.5% 0;}
.form .question_box { text-align:center; margin-bottom: 6%;}
.form .question_box img {width:100%;}
.form .question_box .question {margin: 0 auto 4%; width: 90%;}
.form .question_box .q_select label {padding:0 5.5%; font-size: 235%; line-height: 1.24;}

.form .db-box {background: #eaeaea; padding: 3% 0; width: 90%; margin: 0 auto; border-radius: 10px;}

/* input css*/
.input_box {margin: 3.5% auto 2.3%; width: 74%;}
.input_box .input_row {background: #fff; border-radius: 10px; border: 1px solid #afafaf;}
.input_box .input_row .title {width: 35%;}
.input_box .input_row .title img {width: 100%;}
.input_box .input_row:not(:last-child) {margin-bottom: 2.5%;}
.input_box .input_row .input_label {width: auto; text-align: left; font-size: 28px; font-weight: 400; color: #000;}
.input_box .input_row .inp {padding: 0.55em 0; font-size: 215%; text-align: center;}
.input_box .input_row .inp::placeholder {color: #bfbfbf;}

.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}
.form .agBox {font-size: 100%;}

.form .description {margin: 3.2% auto 0;}

/* 팝업창 */
.popUp {padding: 5% 0; width: 80%; background: #fff; border-radius: 0.8rem; position: absolute; top: 50%;
left: 50%; transform: translateX(-50%); z-index: 9999; display: none;}
.popUp .img-area:nth-child(1) {width: 10%; margin: 0 auto 3%;}
.popUp .img-area:nth-child(2) {width: 80%; margin: 0 auto;}

/* 실시간 신청 현황 */
.sign_wrap {width: 100%; overflow: hidden; background: #333;}
.sign_wrap .img-area {width: 41%; margin: 3% auto;}
.sign_wrap .container.sign {}
.sign {padding: 1% 0; display: flex; gap: 6%;}
.top_txt {font-size: 250%; font-family: 'noto sans kr'; font-weight: 700; text-align: center; padding: 2% 0;}
/* .subscribe {background: none; display: flex; gap: 1%; padding: 0; width: max-content; animation: slide 30s linear infinite;}
.subscribe:nth-child(2) {margin-left: 1%;}
.subscribe .content {border-radius: 0.8em; padding: 1% 1%; background-color: #fff; border-bottom: none; flex-shrink: 0;} */
.subscribe {display: inline-flex; background-color: transparent; gap: 2%;}
.subscribe .content {display: inline-block; white-space: nowrap; animation: slide 10s linear infinite; border-radius: 0.8em; padding: 13% 20%; background-color: #424242; border-bottom: none; flex-shrink: 0;
}

.subscribe .content {background: #424242; color: #fff;}
.subscribe .content .msg {font-size: 150%; font-family: "Pretendard-Regular", sans-serif; margin-bottom: 4.2%}
.subscribe .btn_moreSubscribe {display: none;}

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

/* 신정현황 애니메이션 */

@keyframes slide {
	0% {transform: translateX(25%);}
	100% {transform: translateX(-150%);}
}

.form .submit {width: 90%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

.form .description p, .form .description span {font-size: 80%; font-weight: normal; margin: 0;}

@media screen and (max-width: 768px) {
}

@media screen and (max-width: 430px) {
    .subscribe .content {padding: 10% 10%;}
    .form .question_box .q_select label {font-size: 150%;}
    .form .description {flex-flow: column;}
    .input_box .input_row .inp {font-size: 130%;}
	.form .agBox {font-size: 75%;}
	.subscribe .content .msg {font-size: 130%;}
}

@media screen and (max-width: 395px) {
    .input_box .input_row .inp {font-size: 100%;}
    .subscribe .content .msg {font-size: 120%;}
    .subscribe .content {}
    .form .question_box .q_select label {font-size: 130%;}
}
</style>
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
            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
        </ol>
	</div>	
</div>
<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

            <div class="formContents">
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="예"><span>예</span></label>
                        <label><input type="radio" name="tadd1" value="아니요"><span>아니요</span></label>
                    </div>
                </div>
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd2" value="예"><span>예</span></label>
                        <label><input type="radio" name="tadd2" onclick="closeFn()" value="아니요"><span>아니요</span></label>
                    </div>
                </div>
                <div class="db-box">
                    <div class="agBox">
                        <label><input name="agBox" type="checkbox"><span>개인 정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                    </div>
                    <div class="formGroup">
                        <div class="input_box">
                            <div class="input_row">
                                <input type="text" name="name" id="name" value="" class="inp" required="" autocomplete="off" placeholder="이름">
                            </div>
                            <div class="input_row">
                                <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                            </div>
                            <div class="input_row">
                                <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호('-')없이 입력">
                            </div>
                        </div>
                    </div>
                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
                </div>
					<div class="description">
		                <span id="target">대상 : ${resVo.target}</span>
		                <p id="event-period"></p>
		                <!-- <div class="ad_txt">안심하세요! <?=$this->landing['agent']?>에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div> -->
		            </div>
            </div>
            <!-- 신청자 현황 -->
            <div class="sign_wrap">
				<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
                <div class="container sign">
					<div class="subscribe_group marquee__group subscribe"></div>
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

    <div class="popUp hide">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.png"></div>
    </div>

    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();

		initDate();
		
		getComment('1995'); // 댓글 관련 함수
		$('.subscribe').on("click", ".btn_moreSubscribe", function(e) {
			$('.btn_moreSubscribe').prop('disabled', true);
			e.preventDefault();
			getComment('1995');
		});
	});

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.overlay').fadeIn();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.overlay').fadeOut();
        $('.agreeModalBox').fadeOut();
    });

    // 거주지역 팝업 함수
    function closeFn (){
        $('.overlay').fadeIn()
        $('.popUp').fadeIn()
        setTimeout(function(){
            $('.overlay').fadeOut()
            $('.popUp').fadeOut()
        },2000)
    }

    // Comment Start
	function returnComment(resultData, meoreData){
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in resultData) {
				var html  = '<div class="content" data-id="'+ data[v].seq +'">';
					html += '	<div class="msg">'+ data[v].memo +'</div>';
					html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
					html += '	<div class="date">'+ data[v].regDate +'</div>';
					html += '</div>';
				
				$(obj).append(html);
			}
		});
	}
	// Comment End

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
	
	let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
	if (!selectedRadio2) {
		alert("설문2 항목을 선택해주세요.");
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