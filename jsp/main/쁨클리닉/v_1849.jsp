<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

/* 상단 비디오 */
.video-box {position: relative;}
#location {position: absolute; bottom: 37%; left: 10%; width: 40%;}

/* 상단 월 혜택 */
#month {color: #4d1b4c; font-size: 250%; line-height: 1; position: absolute; top: 23%; left: 20.2%; font-weight: 700; transform: rotate(-4deg); text-align: center;}

/* form 영역*/
.formContent {background: #3f003e; padding: 5%;}
.form-inner {background: #fff;border-radius: 2em; padding: 5% 5% 3%;}

/* db영역 */
.user-info {display: flex; flex-flow: row wrap; gap: 2%; width: 100%;}
.form .user-info input {border: 1px solid #aeaeae; border-radius: 1em; padding: 5%; font-size: 150%;}
.form .user-info input:nth-of-type(1),
.form .user-info input:nth-of-type(2) {width: 49%; margin-bottom: 2%;}

.form .agBox{width: 100%; margin: 0 auto; padding: 2% 0;}
.form .submit {width: 100%; margin: 0 auto;}
.form .submit input[type="image"]{animation: pulsating 0.8s linear infinite; -webkit-animation: pulsating 0.8s linear infinite;}

.notice {color: #fff; text-align: center; font-size: 90%; padding: 5% 0 0; font-weight: 300; line-height: 1.5;}

/* 버튼 효과 */
@keyframes pulsating {
    0% {
        transform: scale(1);
        opacity: 0;
    }
    50% {
        transform: scale(0.95);
    }
    100% {
        transform: scale(1);
        opacity: 1;
    }
}


@media screen and (max-width: 480px){
	.form .user-info input {padding: 3%; border-radius: 0.8em; font-size: 130%;}
	.notice {font-size: 60%;}
	#month {font-size: 150%;}
}

</style>
<div id="wrap">
	<div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
		<div class="img-area">
			<img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg">
			<span id="month"></span>
		</div>
	</div>
    <div class="video-box">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
        <video id="location" playsinline="" muted="" loop="" src="//static.resta.co.kr/event/v_${eventSeq}/video.mp4" type="video/mp4"></video>
		<script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
	</div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

			<div class="formContent">
				<div class="form-inner">
					<div class="user-info">
						<input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="성함">
						<input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
						<input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호 ('-'제외)">
					</div>
					
					<div class="agBox">
						<label><input name="agBox" type="checkbox"><span>개인정보 수집 이용 동의</span></label><a href="#" class="btn-agreement">[자세히 보기]</a>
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

					<div class="submit"><input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>

					<div class="description">
						<p id="event-period"></p>
						<div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
						<span>대상 : ${resVo.target}</span>
					</div>
				</div>

				<div class="notice">개인에 따라 시술 결과는 다를 수 있으며, 붓기나 멍이 생길 수 있습니다.<br>※쥬베룩 볼륨(1CC기준):8.9만원 → 4.5만원</div>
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

	//month 혜택
	$(document).ready(function () {
		var now = new Date();
		var month = now.getMonth() + 1; // getMonth()는 0부터 시작하므로 +1 필요

		$('#month').html(month + '월'+ '<br>' + '혜택');
	});

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		// if (!selectedRadio1) {
		// 	alert("설문1 항목을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		// }
		
		/*
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		if (!selectedRadio2) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		}

		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`);
		if (!selectedRadio3) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
		}
		*/

		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			// ,'add1': '설문'
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script> 