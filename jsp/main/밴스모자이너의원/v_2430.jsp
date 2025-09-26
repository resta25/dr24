<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

#wrap {}
.form {background: linear-gradient(180deg,rgba(60, 194, 255, 1) 0%, rgba(223, 246, 254, 1) 100%); padding-bottom: 5%;}
.top-img {width: 85%; margin: 0 auto; padding: 5% 0;}

/* 신청자 수 CSS */
.remaining-box {background: #f4f4f4; padding: 2% 0;}
.remaining-box .remaining-box-inner {background: #5b5b5b; padding: 2% 0; width: 80%; margin: 0 auto; border-radius: 2em; text-align: center; color: #fff; font-size: 140%;}
#remaining-num {color: #fefb00;}

/* 설문영역 */
.question-bg {background: #4d8abe; margin: 0 5%; padding: 5% 0; border-radius: 1rem;}
.question_area {background: #fff; margin: 0 5%; border-radius: 1rem; padding-top: 9%;}
.clip-img {position: absolute; top: -3%; left: 50%; transform: translateX(-50%); width: 60%;}

.question_area .question {width: 80%; margin: 0 auto; padding-top: 5%;}
.question_area .question img {width: 100%;}
.question_container {display: flex; align-items: center; justify-content: space-between; gap: 10%; padding: 5% 5% 7%;}
.question_container img{width: 100%;}
.question_container .question_box {width: 50%;}
.question_container .question_box .q_select {display: flex; flex-direction: column; width: 100%;}
.question_container .question_box .q_select label {width: 100%;}
.question_container .question_box .q_select label:not(:last-child) {margin-bottom: 2%;}
.question_container .question_box .q_select label img {width: 100%;}
.monitor{width: 50%;}

.question_wrap {padding: 0 5%;}
.question_wrap .q_text {text-align: center; background: #e8f7fe; border: 1px solid #2f74af; color: #144283; padding: 0.5rem 0; font-size: 1.6rem;}
.question_wrap .q_select {background: #fff; border: 1px solid #2f74af; border-top: 0; font-size: 1.4rem; display: flex; align-items: center; justify-content: center; gap: 5%; padding: 1rem 0;}


/* db영역 */
.form .db-box {padding: 0 5%;}
.form .user-info {display: flex; flex-flow: row wrap; border: 1px solid #2f74af; border-top: 0; box-sizing: border-box;}
.form .user-info .legend {background: #e8f7fe; color: #144283; width: 50%; text-align: center; font-size: 1.6rem; padding: 0.5rem 0; border-right: 1px solid #2f74af; box-sizing: border-box; border-bottom: 1px solid #2f74af;}
.form .user-info .legend:nth-of-type(2) {border-right: 0;}
.form .user-info input {width: 50%; text-align: center; font-size: 1.6rem; padding: 1rem 0; border-right: 1px solid #2f74af;}
.form .user-info input:nth-of-type(2) {border-right: 0;}

.form .formContents{padding:5% 0;}
.form .agBox{margin: 2% auto;}
.form .agreement{width: 80%;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before{border: 2px solid #111;}
.form .submit input[type="image"]{animation: pulsating 0.8s linear infinite;}

.form .description {width: 100%; display: flex; justify-content: center; align-items: center; gap: 5%; padding: 5% 0;}
.form .description span,
.form .description p {padding: 0; font-size: 80%; font-weight: normal; margin: 0;}

/* 결과영역 */
.result-box {width: 100%; margin: 5% auto; position: relative;}
.result-box img {width: 100%;}
#result {font-size: 2rem; position: absolute; top: 50%; transform: translateY(-50%); left: 3%;}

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
    .form .user-info .legend,
    .question_wrap .q_text {font-size: 1.4rem;}
    .question_wrap .q_select label span {font-size: 1rem;}
    #result,
    .form .user-info input {font-size: 1rem;}
    .form .description {flex-direction: column;}
    .form .agBox {margin: 5% auto 2%; }
    .form .description {padding-top: 0;}
}

@media screen and (max-width: 395px){
    .question_wrap .q_select label span {font-size: 0.8rem;}
}
</style>
<div id="wrap"> 
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="img-area top-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>

        <div class="question-bg">
            <div class="question_area img-area">
                <div class="img-area clip-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/clip_img.png"></div>
                <div class="question img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
                <div class="question_container">
                    <div class="monitor"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_00.png"></div>
                    <div class="question_box">
                        <div class="q_select">
                            <label><input type="radio" name="tadd1" value="이마"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                            <label><input type="radio" name="tadd1" value="정수리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                            <label><input type="radio" name="tadd1" value="옆,뒷머리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                            <label><input type="radio" name="tadd1" value="여러부위"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
                        </div>
                    </div>
                </div>
                <div class="question_wrap">
                    <div class="q_text">연령대</div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd2" value="20대"><span>20대</span></label>
                        <label><input type="radio" name="tadd2" value="30대"><span>30대</span></label>
                        <label><input type="radio" name="tadd2" value="40대"><span>40대</span></label>
                        <label><input type="radio" name="tadd2" value="50대 이상"><span>50대 이상</span></label>
                    </div>
                </div>
                
                <div class="db-box">
                    <div class="user-info">
                        <span class="legend">이름</span>
                        <span class="legend">연락처</span>
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름"> <!-- 이름 -->
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처"> <!-- 연락처 -->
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
            
                    <div class="result-box">
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png">
                        <span id="result"></span>
                        <script>$('input[name="name"]').keyup(function(){$("#result").text($('input[name="name"]').val());});</script>
                    </div>
                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
                    
                    <div class="description">
                        <p id="event-period"></p>
                        <span>대상 : ${resVo.target}</span>
                    </div>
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

    <div class="subscribe" data-limit=""></div>

	<div class="container">
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div> -->
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>
    
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`); // 댓글 관련 함수
        $('.subscribe').on("click", ".btn_moreSubscribe", function(e) {
            $('.btn_moreSubscribe').prop('disabled', true);
            e.preventDefault();
            getComment(`${eventSeq}`);
        });
	});

    function returnComment(resultData, meoreData){
        var today = new Date();   
            var month = today.getMonth() + 1;
            var dateNum;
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
            if(meoreData > 10) {
                $(obj).append('<button type="button" class="btn_moreSubscribe">댓글 더보기 &raquo;</button>');	
            }
        });
    }

    // 설문이미지 Click bind
    $('[name*="add"]').bind('click', function() {
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
        $('.monitor').children('img').attr('src', '//static.resta.co.kr/event/v_${eventSeq}/select_0'+(Number($(this).parents('label').index())+1)+'.png');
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
		
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		if (!selectedRadio2) {
			alert("설문을 선택해주세요.");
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
			// ,'age': '나이'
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