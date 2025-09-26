<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
.page:not(.page[data-value="1"]) {display: none;}
#wrap {overflow: hidden; height: 100vh; width: 100%; max-width: 600px; font-family: 'Pretendard';}
.next-btn {width: 100%; margin: 1.2rem auto 2rem;}
.form {background-color:  #ebedf0; padding: 2rem; height: 100%;}

:root {
    --form-font-size: 2.5em;
    --common-padding: 4em;
    /* --circle-size: 2rem */

    --color-blue: #313af9;
    --color-purple: #6a28ff;
    --color-yellow: #3578e5;
}

/* text-area */
.text-area {background: #fff; padding: 2.5rem 0; text-align: center; border-radius: 0.5rem; box-shadow: 0px 4px 10px 0 rgba(215, 217, 221, 0.45);}
.text-area .l-txt {font-size: 2.8rem; font-weight: 600; line-height: 1.23; padding-bottom: 1.8rem;}
.text-area .s-txt {font-size: 1.7rem; line-height: 1.38; letter-spacing: -0.52px;}

/* 설문영역 */
.question-box {padding: 1rem; background: #fff; box-shadow: 0px 4px 10px 0 rgba(215, 217, 221, 0.45); margin-top: 1.1rem; border-radius: 0.5rem;}
.question {font-size: 2.2rem; font-weight: 600; padding-bottom: 1rem; padding-left: 1.5rem; display: flex ; align-items: center; gap: 0.5rem;}
.question img {width: 4%;}
.q_select {display: flex; flex-direction: column; }
.q_select label {display: flex; align-items: center; gap: 1rem; border: 1px solid #d5d5d5; padding: 0.5rem 0 0.5rem 1rem; border-radius: 0.4rem;}
.q_select label:not(:last-of-type) {margin-bottom: 0.5rem;}
.q_select label span {font-size: 1.6rem;}
/* select CSS */
.form .input_box .select_box .select {margin: 0 auto; padding: 0; width: 100%; font-family: inherit; font-size: inherit; border: none; color: #000; background: transparent;}
.form .input_box .select_box .select option {color: #000;}
/* 설문 셀렉 원 CSS */
.form .q_select .select_label .sel-circle--outer {--circle-size: 0.7rem; position: relative; padding: 0.34em; width: var(--circle-size); height: var(--circle-size); border-radius: 999px; border: 2px solid #000;}
.form .q_select .select_label .sel-circle--outer .sel-circle--inner {width: 100%; height: 100%; border-radius: 999px; background-color: #fff;}
.form .q_select .select_label:has(.inp:checked) {border-color: var(--color-yellow);}
.form .q_select .select_label:has(.inp:checked) span {color: var(--color-yellow);}
.form .q_select .select_label:has(.inp:checked) .sel-circle--outer {border-color: var(--color-yellow);}
.form .q_select .select_label:has(.inp:checked) .sel-circle--outer .sel-circle--inner {background-color: var(--color-yellow);}


/* db영역 */
.formGroup {background: #fff; padding: 1rem; border-radius: 0.5rem;   box-shadow: 0px 4px 10px 0 rgba(215, 217, 221, 0.45);}
.user-box .user-info {display: flex; flex-direction: column; background: #fff; border: 1px solid #d5d5d5; border-radius: 0.4rem; padding: 1rem 0 1rem 1.5rem; margin-bottom: 0.4rem;}
.user-box .user-info .legend {font-size: 1.5rem; color: #000; padding-bottom: 0.5rem;}
.user-box .user-info input {font-size: 1.5rem;}

/* 개인정보 처리방침 */
.form .agBox {text-align: left; margin: 0; width: 100%; color: #5e5e5e;}
.form .agBox a {font-weight: normal;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {width: 10px; height: 10px;}

/* submit */
.form .submit {width: 100%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

/* 이벤트기간, 대상, 문구 */
.form .description {padding: 1rem 0;}
.form .description p,
.form .description span,
.form .description .ad_txt {padding: 0; font-weight: normal; font-size: 0.7rem;}

.notice {position: absolute; bottom: 1rem; border-radius: 0.5rem;}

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


@media screen and (max-width: 768px) {
}

@media screen and (max-width: 430px) {
    .form {padding: 1.5rem;}
    .text-area {}
    .text-area .l-txt {font-size: 1.8rem;}
    .text-area .s-txt {font-size: 1.2rem;}
    .question {font-size: 1.7rem; padding-left: 1rem; padding-bottom: 0.5rem;}
    .user-box .user-info {padding: 0.7rem 0 0.7rem 0.9rem;}
    .user-box .user-info .legend {font-size: 1.2rem; padding-bottom: 0.3rem;}
    .user-box .user-info input {font-size: 1.2rem;}
    
}
@media screen and (max-width: 395px) {
    .text-area {padding: 1.9rem 1rem;}
    .text-area .l-txt {font-size: 1.5rem;}
    .text-area .s-txt {font-size: 1rem;}
    .question {font-size: 1.4rem;}
    .q_select label {gap: 0.5rem;}
    .q_select label span {font-size: 1.2rem;}
    .form .q_select .select_label .sel-circle--outer {width: 0.5rem; height: 0.5rem;}
}
@media screen and (max-width: 395px){
    .notice {bottom: 0.5rem;}
}

</style>
<!-- INCULDE -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard.css" type="text/css"/>
<!-- INCULDE -->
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
            <br/>
            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
        </ol>
	</div>	
</div>
<div id="wrap">
    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">

            <section class="page" data-value="1">
                <div class="text-area">
                    <div class="l-txt">
                        효과 UP 통증 DOWN<br/>울쎄라프라임 체험자 급구
                    </div>
                    <div class="s-txt">
                        정교함과 효율성을 높인 고강도 초음파 리프팅<br/>울쎄라 프라임!<br/><b>단돈 25만원으로 리프팅 체험하세요</b>
                    </div>
                </div>
                <div class="question-box">
                    <div class="question">
                        연령대를 선택해주세요
                    </div>
                    <div class="q_select">
                        <label class="select_label">
                            <div class="sel-circle--outer"><div class="sel-circle--inner"></div></div>
                            <input type="radio" name="tadd1" class="inp" value="20대">
                            <div class="sel_item"><span>20대</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer"><div class="sel-circle--inner"></div></div>
                            <input type="radio" name="tadd1" class="inp" value="30대">
                            <div class="sel_item"><span>30대</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer"><div class="sel-circle--inner"></div></div>
                            <input type="radio" name="tadd1" class="inp" value="40대">
                            <div class="sel_item"><span>40대</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer"><div class="sel-circle--inner"></div></div>
                            <input type="radio" name="tadd1" class="inp" value="50대 이상">
                            <div class="sel_item"><span>50대 이상</span></div>
                        </label>
                    </div>
                    <div class="next-btn img-area" onclick="goToNextPage(1,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/next.png"></div> 
                </div>
            </section>
            
            <section class="page" data-value="2">
                <div class="formGroup">
                    <div class="question">연락처 정보 <img src="//static.resta.co.kr/event/v_${eventSeq}/icon_01.png"></div>
                    <div class="user-box">
                        <div class="user-info">
                            <span class="legend">이름</span>
                            <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="답변을 입력하세요.">
                        </div>
                        <div class="user-info">
                            <span class="legend">전화번호</span>
                            <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="답변을 입력하세요.">
                        </div>
                    </div>
                    <div class="agBox">
                        <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                    </div>
                    <div class="submit">
                        <input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" />
                    </div>
                    <div class="description">
                        <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일까지")?></p>
                        <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                        <span>대상 : ${resVo.target} </span>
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
        <div class="img-area notice"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    // 다음 페이지로 이동
	function goToNextPage(pageNum) {
        $('[data-value="' + pageNum + '"]').fadeOut(function() {
            $('[data-value="' + (pageNum + 1) + '"]').fadeIn();
            $(pageNum).scrollTop(0);
        });
	}
    
    // 버튼 페이지 이동 함수 (설문)
	function goToNextPage(num, obj) {
        if($('input[name="tadd' + num + '"]').is(':checked')) {
            $('[data-value="' + num + '"]').fadeOut(function() {
                $('[data-value="' + (num + 1) + '"]').fadeIn();
                $(num).scrollTop(0);
            });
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
			// ,'age': '나이'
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