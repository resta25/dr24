<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Paperlogy';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/2408-3@1.0/Paperlogy-1Thin.woff2') format('woff2');
    font-weight: 100;
    font-style: normal;
}
@font-face {
    font-family: 'Paperlogy';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/2408-3@1.0/Paperlogy-4Regular.woff2') format('woff2');
    font-weight: 400;
    font-style: normal;
}
@font-face {
    font-family: 'Paperlogy';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/2408-3@1.0/Paperlogy-7Bold.woff2') format('woff2');
    font-weight: 700;
    font-style: normal;
}
#wrap {font-family: 'Paperlogy';}
/* 신청자 수 CSS */
.remaining-box {background: #f4f4f4; padding: 2% 0;}
.remaining-box .remaining-box-inner {background: #5b5b5b; padding: 2% 0; width: 80%; margin: 0 auto; border-radius: 2em; text-align: center; color: #fff; font-size: 140%;}
#remaining-num {color: #fefb00;}

.question {width: 80%; margin: 0 auto; padding-top: 5%;}
.question_container {display: flex; align-items: center; justify-content: space-between; gap: 10%; padding: 5% 5% 7%;}
.question_container img{width: 100%;}
.question_container .question_box {width: 50%;}
.question_container .question_box .q_select {display: flex; flex-direction: column; width: 100%;}
.question_container .question_box .q_select label {width: 100%;}
.question_container .question_box .q_select label:not(:last-child) {margin-bottom: 2%;}
.question_container .question_box .q_select label img {width: 100%;}

.monitor{width: 50%;}

/* db영역 */
.form .db-box {padding: 5%; background: #f3f8ff;}
.form .user-info {display: flex; flex-flow: row wrap; gap: 2%;}
.form .user-info input {background: #fff; border: 1px solid #a1a4aa; padding: 0.8em; font-size: 150%; text-align: center; border-radius: 0.5em; width: 49%; margin-bottom: 2%;}
.form .user-info input:nth-of-type(3) {width: 100%;}

.form .formContents{padding:5% 0;}
.form .agBox{margin: 2% auto;}
.form .agreement{width: 80%;}
.form input[type="radio"] + span:before{border-radius: 0;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before{border: 2px solid #111;}
.form .submit input[type="image"]{animation: pulsating 0.8s linear infinite;}

.form .description {margin: 2% auto;}
.form .description .ad_txt {padding-top: 2%;}
.form .description p {padding-top: 2%;}

/* 신청현황 */
.subscribe-wrap {background: #fff; padding: 7% 5% 5%; border-top: 2px solid #b4b6bb;}
.subscribe-wrap .img-area {width: 60%; margin: 0 auto;}
.subscribe {height: 250px; overflow: hidden; margin-top: 3%; padding: 0;}
.subscribe .content {padding: 0.7em 0.7em; display: flex;  border-bottom: 1px solid #ccc; margin: 1% 0; justify-content: space-between; background: #f3f3f3; font-weight: 400; border-bottom: none;}
.subscribe .content > div {margin-right: 8%; padding: 0;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content .add1 {width: 15%;}
.subscribe .content .text { text-align: center; background: #d4d4d4; width: 13%; padding: 0.2em 0;}
.yellow-bg { background-color: #fdff52 !important;}

/* 버튼 효과 */
@keyframes pulsating {
    0% {transform: scale(1);}
    50% {transform: scale(0.95);}
    100% {transform: scale(1);}
}

@media screen and (max-width: 640px){
}

@media screen and (max-width: 500px){
}

@media screen and (max-width: 430px){
    .subscribe {height: 200px; margin-top: 6%;}
    .subscribe .content > div {margin-right: 0;}
    .subscribe .content .add1 {width: 25%;}
    .subscribe .content .text {width: 20%;}
}

@media screen and (max-width: 375px){
}
</style>
<div id="wrap"> 
    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
	</div>

    <div class="form">
        <form   form id="form-1" method="POST" accept-charset="utf-8">

        <div class="question_area img-area">
            <div class="question img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
            <div class="question_container">
                <div class="monitor"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_00.png"></div>
                <div class="question_box">
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="이마/헤어라인"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off..png"></label>
                        <label><input type="radio" name="tadd1" value="정수리/가르마"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off..png"></label>
                        <label><input type="radio" name="tadd1" value="옆,뒷머리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off..png"></label>
                        <label><input type="radio" name="tadd1" value="여러부위"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off..png"></label>
                    </div>
                </div>
            </div>
        </div>

        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>

        <div class="db-box">
            <div class="user-info">
                <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름"> <!-- 이름 -->
                <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이"> <!-- 나이 -->
                <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호 ('-'없이)"> <!-- 연락처 -->
            </div>
            <div class="agBox">
                <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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
    
            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
            
            <div class="description">
                <span>대상 : ${resVo.target}</span>
                <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <p id="event-period"></p>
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

    <div class="subscribe-wrap">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
        <div class="subscribe" data-limit=""></div>
    </div>

	<div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>
    
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
		getComment(`${eventSeq}`);
	});

    function returnComment(resultData, meoreData){
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in resultData) {
				var statusText = Math.random() < 0.5 ? '접수중' : '신청완료'; // 랜덤으로 '접수중' 또는 '접수완료' 선택
				var backgroundClass = statusText === '신청완료' ? 'yellow-bg' : ''; // '접수완료'일 경우에만 클래스 추가
				var html  = '<div class="content" data-id="'+ data[v].seq +'">';
					html += '	<div class="date">'+ data[v].regDate +'</div>';
					html += '	<div class="name">'+ data[v].name +'</div>';
					html += '	<div class="add1">'+ data[v].add1 +'</div>';
					html += '    <div class="text ' + backgroundClass + '">' + statusText + '</div>'; // 랜덤 텍스트 및 클래스 적용
					html += '</div>';
				$(obj).append(html);
			}
		});
	}

    setInterval(function(){
        $('.subscribe .content:first').slideUp(function(){
            $(this).show().parent().append(this)
        })
    },2000);

    // 설문이미지 Click bind
    $('[name*="add"]').bind('click', function() {
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
        $('.monitor').children('img').attr('src', '//static.resta.co.kr/event/v_${eventSeq}/img_0'+(Number($(this).parents('label').index())+1)+'.png');
    });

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
			,'add1': '설문'
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>