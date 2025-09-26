<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {}
.popup {width: 90%; position: absolute; top: 50%; left: 50%; transform: translateX(-50%); z-index: 999; display: none;}

/* 설문영역 */
.question-bg {position: relative;}
.question_container {position: absolute; top: 13%; left: 50%; transform: translateX(-50%); width: 90%;}
.question_box {padding-bottom: 5%;}
.question_box .question {font-size: 250%; text-align: center; font-weight: 700; letter-spacing: -1px; line-height: 1.2; padding-bottom: 3%;}
.question_box .q_select {display: flex; align-items: center; justify-content: center; gap: 4%;}
.question_box .q_select label {}
.question_box .q_select label span {font-size: 220%; font-weight: 600;}
.form input[type="radio"] + span:before {border-radius: 0;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #ff4200;}

/* db영역 */
.db-box {position: absolute; top: 17%; left: 50%; transform: translateX(-50%); width: 90%;}
.form .description {background-color: #fff; padding: 1em 0; border-radius: 1em;}
.form .description p {color: #0087eb; font-weight: normal;}

.user-box {display: flex; flex-flow: row wrap; gap: 1%; width: 100%; padding-top: 5em;}
.user-box .user-info {background-color: #fff; border-radius: 1em; padding: 0.8em;}
.user-box .user-info .legend {font-size: 140%;}
.form .inp {height: auto;}
.user-box .user-info input {padding: 0.7em 0 0.3em 0; font-size: 140%;}
.user-box .user-info:nth-of-type(1),
.user-box .user-info:nth-of-type(2) {width: 46%; margin-bottom: 0.5em;}
.user-box .user-info:nth-of-type(3) {width: 100%;}

.form .agBox {color: #fff; width: 100%; margin: 2em 0;}
.form .submit input[type="image"] {width: 49%;}


/* 실시간 신청 현황 */
.sign_wrap {width: 100%; overflow: hidden; background: #4f89b9;}
.subscribe {display: inline-flex; background-color: transparent; gap: 2%;}
.subscribe .content {display: inline-block; white-space: nowrap; animation: slide 10s linear infinite; border-radius: 0.8em; padding: 2em 1em; background-color: #fff; border-bottom: none; flex-shrink: 0;}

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


@media screen and (max-width: 768px) {
}

@media screen and (max-width: 430px) {
	#wrap {font-size: 2.2vw;}
	.form .description p,
	.form .description span,
	.form .description .ad_txt {font-size: 110%; padding: 0;}
	.db-box {top: 15%;}
	.user-box {gap: 2%; padding-top: 4em;}
	.user-box .user-info:nth-of-type(1),
	.user-box .user-info:nth-of-type(2) {width: 45%;}
	.user-box .user-info input {padding: 0.2em 0 0.3em 0;}
	.form .agBox {margin: 1em 0;}
	.popup {top: 46%;}
}

@media screen and (max-width: 395px) {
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
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

			<div class="popup"><div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/pop_up.png"></div></div>

			<div class="question-bg img-area">
				<img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png">
				<div class="question_container">
					<div class="question_box">
						<div class="question">Q. 현재 거주 중인 곳은?</div>
						<div class="q_select">
							<label><input type="radio" name="tadd1" value="서울"><span>서울</span></label>
							<label><input type="radio" name="tadd1" value="경기"><span>경기</span></label>
							<label><input type="radio" name="tadd1" value="그 외 지역"><span>그 외 지역</span></label>
						</div>
					</div>
					<div class="question_box">
						<div class="question">Q. 백내장 수술이나<br>상담 받으신 적 있으십니까?</div>
						<div class="q_select">
							<label><input type="radio" name="tadd2" value="예" onclick="closeFn()"><span>예</span></label>
							<label><input type="radio" name="tadd2" value="아니요"><span>아니요</span></label>
						</div>
					</div>
				</div>
			</div>

			<div class="form-bg img-area">
				<img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.png">
				
				<div class="db-box">
					<div class="description">
						<p id="event-period"></p>
						<div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
						<span id="target">대상 : ${resVo.target}</span>
					</div>
					<div class="user-box">
						<div class="user-info">
							<span class="legend">이름</span>
							<input type="text" name="name" id="name" value="" class="inp" required="" autocomplete="off">
						</div>
						<div class="user-info">
							<span class="legend">나이</span>
							<input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2">
						</div>
						<div class="user-info">
							<span class="legend">전화번호</span>
							<input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11">
						</div>
					</div>
					<div class="agBox">
                        <label><input name="agBox" type="checkbox"><span>개인 정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                    </div>
					<div class="submit">
						<input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
						<input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
					</div>
				</div>
			</div>

            <!-- 신청자 현황 -->
            <div class="sign_wrap">
				<div class="subscribe_group marquee__group subscribe"></div>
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
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.png"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
		getComment(`${eventSeq}`); // 댓글 관련 함수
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

    // 설문2 팝업 이벤트
	function closeFn() {
		$('.overlay').fadeIn();
		$('.popup').fadeIn();

		setTimeout(function () {
			$('.overlay').fadeOut();
			$('.popup').fadeOut();
		}, 2000);
		
		// '예' 라디오 버튼 해제
		$('input[name="tadd2"][value="예"]').prop('checked', false);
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