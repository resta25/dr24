<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
* {font-family: "Noto Sans KR", sans-serif;}
#wrap {overflow: hidden; background: #ffc2d6;}

/* 설문영역 */
.question_container {padding: 5%;}
.form .question_box { padding: 1% 0 3%; }
.form .question {font-size: 250%; color: #ff4281; font-weight: 700; letter-spacing: -2px; padding-bottom: 2%;}
.form .q_select {display: flex; justify-content: flex-start; gap: 5%; padding-left: 5%;}
.form .q_select label {}
.form .q_select label span {font-size: 150%;}

.form input[type="radio"] + span:before {border-radius: 0;}

/* db 영역 */
.user_box {}
.user-top {display: flex; justify-content: space-between; padding-bottom: 2%; gap: 2%;}
.formContents .user_info {display: flex; align-items: center; gap: 1.2rem;}
.formContents .user_info .title {font-size: 150%; font-weight: 700; display: block; color: #ff4281; width: 37%; text-align: left;}
.formContents .user-top .user_info:nth-of-type(2) .title {width: 20%;}
.formContents .user-bottom .user_info .title {width: 15%;}
.formContents .user_info input { background: #fff; font-size: 130%; border: solid 1px #000; padding: 0.8em;}
.formContents .user_info input::placeholder {color: #9d9d9d; font-size: 100%;}


.form .formContents {padding-bottom: 5%;}
.form .description { width: 98%; text-align: center; margin: 0 auto; padding: 0; }
.form .description p { font-weight: bold; font-size: 95%; margin: 0 auto; padding: 0.5% 0; letter-spacing: -0.5px; }
/* .form .user_info {width: 80%; margin: 0 auto; padding: 5% 0 3%;}
.form .user_info div {margin-bottom: 3%; position: relative;}
.form .user_info div img {width: 100%;} */

.form .submit {width: 100%; margin: 0 auto; display: flex; gap: 2%;}
.form .submit input[type="image"] {width: 49%;}

.form .agBox {font-family: 'noto sans kr'; margin: 1% auto;}

/* 실시간 신청 현황 */
.sign_wrap {width: 100%; overflow: hidden; background: #fff;}
.title {font-size: 200%; font-weight: 700; text-align: center; color: #ff4281; padding: 2% 0 3%;}
.sign {padding: 1% 0 1.5em; display: flex; width: 100% !important; margin-right: 2.5em;}
.subscribe {background: none; display: flex; gap: 2%; padding: 0;animation: slide 30s linear infinite; flex-shrink: 0;  padding-bottom: 2em;}
.subscribe .content {padding: 1.5em; background-color: #fff; border-bottom: none; flex-shrink: 0;}
.subscribe .content .msg {font-size: 130%;}

/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}

@media screen and (max-width: 480px){
    .form .question {font-size: 170%;}
    .form .q_select label span {font-size: 120%;}
    .formContents .user_info .title,
    .formContents .user_info input {font-size: 110%; padding: 0.5em;}
    .formContents .user_info {gap: 1rem;}
    .formContents .user-top .user_info:nth-of-type(2) .title {width: 25%;}
    .formContents .user_info .title {width: 41%;}

    .title {font-size: 180%;}
    .subscribe .content {font-size: 80%;}
}
@media screen and (max-width: 430px){
    .formContents .user_info .title {width: 45%;}
}
@media screen and (max-width: 395px){
    .formContents .user_info .title {width: 53%;}
    .formContents .user-bottom .user_info .title {width: 17%;}
    .formContents .user-top .user_info:nth-of-type(2) .title {width: 27%;}
}
</style>

<div id="wrap">
    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">
            <div class="container">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif"></div>
            </div>

            <div class="question_container">
                <div class="question_box">
                    <div class="question">Q. 내 피부 고민은?</div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="잡티"><span>잡티</span></label>
                        <label><input type="radio" name="tadd1" value="주근깨"><span>주근깨</span></label>
                        <label><input type="radio" name="tadd1" value="기미"><span>기미</span></label>
                        <label><input type="radio" name="tadd1" value="복합&기타"><span>복합&기타</span></label>
                    </div>
                </div>

                <div class="formContents">
                    <div class="formGroup">
                        <div class="user_box">
                            <div class="user-top">
                                <div class="user_info">
                                    <span class="title">이름</span>
                                    <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름"> <!-- 이름 -->
                                </div>
                                <div class="user_info">
                                    <span class="title">나이</span>
                                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이"> <!-- 나이 -->
                                </div>
                            </div>
                            <div class="user-bottom">
                                <div class="user_info">
                                    <span class="title">연락처</span>   
                                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호"> <!-- 연락처 -->
                                </div>
                            </div>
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

                    <div class="submit">
                        <input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" />
                        <input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png" />
                    </div>

                    <div class="description">
                        <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일까지")?></p>
                        <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                        <span>대상 : ${resVo.target} </span>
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

    <!-- 신청자 현황 -->
    <div class="subscribe-wrap">
        <div class="title">현재까지 신청자</div>
        <div class="subscribe_group marquee__group subscribe"></div>
    </div>

    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script> 
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
		getComment(`${eventSeq}`);
	});

    //댓글 마퀴
    function returnComment(resultData, meoreData){
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '</div>';
                
                $(obj).append(html);
            }
        });
    }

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
