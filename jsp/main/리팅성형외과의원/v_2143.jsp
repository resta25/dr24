<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Mongdol';
    /* 몽돌 */
    src: url('https://gcore.jsdelivr.net/gh/projectnoonnu/naverfont_08@1.0/Mongdol.woff') format('woff');
    font-weight: normal;
    font-style: normal;
}

@font-face {
    font-family: 'SUIT';
    src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_suit@1.0/SUIT-Regular.woff2') format('woff2');
    font-weight: normal;
    font-style: normal;
}

* {
    box-sizing: border-box;
    font-family: 'SUIT', sans-serif;
}

body {
    font-size: 10px;
}

:root {
    --bg-main: #e6f2fe;
    --bg-note-frame: #26355f;
    --bg-note-inner: #fff;
    --color-label: #ffe9fd;
    --color-main: #ff85c7;
    --border-radius-note: 2.5em;
    --font-size-input: 2.6em;
}

.form {position: relative;padding: 0 3% 3%;background-color: var(--bg-main);}
.note_container {position: relative;padding: 6% 3.5% 3.5%;border-radius: var(--border-radius-note);background: var(--bg-note-frame);box-shadow: rgba(0, 0, 0, 0.3) 0px 3px 8px;}
.note_container .note_inner {padding: 9% 4% 4%;background: var(--bg-note-inner);}
/* note clip css */
.note_container .note_clip {position: absolute;top: 1.5%;left: 50%;transform: translateX(-50%);width: 38%;}
.note_container .note_clip img {width: 100%;}
.video_area {margin-top: 2%;border: 1px solid var(--color-main);overflow: hidden;}
.video_area video {display: block;width: 100%;}
/* 사전접수 css */
.notice_text {display: flex;align-items: center;justify-content: center;gap: 0.3em;padding: 0.4em 0;font-size: 3.4em;font-weight: 800;text-align: center;color: #000;background-color: var(--color-main);}
.notice_text .arrow {font-size: 0.8em;}
/* question_box */
.question_box {border: 1px solid var(--color-main);}
.question_box .question_row {display: grid;grid-template-columns: 23% 1fr;gap: 1.5em;}
.question_box .question_row:not(:last-child) {border-bottom: 1px solid var(--color-main);}
.question_box .question_row .question {padding: 0.7em 1em;display: flex;align-items: center;justify-content: space-between;font-size: var(--font-size-input);font-weight: 700;color: #000;background-color: var(--color-label);}
.question_box .question_row .q_select {display: flex;align-items: center;gap: 1.5em;}
.question_box .question_row .q_select label {font-size: var(--font-size-input);}
.question_box .question_row .q_select .inp {font-size: var(--font-size-input);}
.form .agBox {margin: 3% 0;width: 100%;font-size: 1.6em;text-align: right;}
.form .agreement {width: 100%;font-size: 1.6em}
/* 이름 출력 */
.printing_container {display: flex;justify-content: flex-end;}
.printing_name_box {margin-bottom: 0.9em;padding-bottom: 0.2em;width: 50%;display: grid;grid-template-columns: auto 5em auto;align-items: center;gap: 0.5em;font-size: 3em;border-bottom: 1px solid #000;}
.printing_name_box .printing_name_label {letter-spacing: -0.05em;font-weight: 600;}
.printing_name_box .printing_name_result {text-align: right;font-family: 'Mongdol';font-size: 1.5em;}
.printing_name_box .printing_name_signiture {padding-right: 0.2em;position: relative;text-align: right;font-size: 0.7em;color: #aaa;}
.printing_name_box .printing_name_signiture.active::after {content: '';display: block;position: absolute;top: 50%;right: 0;transform: translateY(-80%) rotate(-45deg);height: 1em;width: 1.5em;border-style: solid;border-color: #ff00c6;border-width: 0 0 0.3em 0.3em;}
/* submit css */
.form .submit {padding: 0;}
.form .submit input[type="image"] {width: 100%;}
.form .description {margin-top: 4%;font-size: 1.7em;}
.form .description span {display: block;margin-bottom: 1%;padding: 0;}
/* radio css */
.form input[type="radio"]+span:before {width: 0.8em;height: 0.8em;}
.form input[type="radio"]+span {padding: 0;}
.form input[type="radio"]+span {padding-left: 1.2em;}
.form input[type="radio"]+span:after {width: 0.95em;height: 0.4em;border-width: 0 0 0.18em 0.18em;}



@media screen and (max-width: 768px) {
    body {
        font-size: 1.3vw;
    }
}
</style>
<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" action="" accept-charset="utf-8">
            <div class="note_container">
                <div class="note_clip"><img src="//static.resta.co.kr/event/v_${eventSeq}/clip.png"></div>
                <div class="note_inner">
                    <div class="container">
                        <div class="img-area"><img
                                src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
                    </div>

                    <div class="video_area">
                        <video id="location" playsinline muted loop
                            src="//static.resta.co.kr/event/v_${eventSeq}/240725.mp4"
                            type="video/mp4"></video>
                        <script>setTimeout(function () { $('#location').trigger('play'); }, 500);</script>
                    </div>

                    <div class="notice_text"><span class="arrow">▼</span> 사전 접수 <span class="arrow">▼</span></div>

                    <div class="question_box">
                        <label class="question_row">
                            <div class="question"><span>성</span><span>명</span></div>
                            <div class="q_select">
                                <input type="text" name="name" id="name" class="inp" required autocomplete="off" maxlength="8" />
                            </div>
                        </label>

                        <label class="question_row">
                            <div class="question"><span>연</span><span>령</span></div>
                            <div class="q_select">
                                <label><input type="radio" name="tage" value="30"><span>30대</span></label>
                                <label><input type="radio" name="tage" value="40"><span>40대</span></label>
                                <label><input type="radio" name="tage" value="50"><span>50대</span></label>
                                <label><input type="radio" name="tage" value="60"><span>60대이상</span></label>
                            </div>
                        </label>

                        <label class="question_row">
                            <div class="question"><span>고</span><span>려</span><span>사</span><span>항</span></div>
                            <div class="q_select">
                                <label><input type="radio" name="tadd1" value="비용"><span>비용</span></label>
                                <label><input type="radio" name="tadd1" value="지속시간"><span>지속시간</span></label>
                                <label><input type="radio" name="tadd1" value="통증"><span>통증</span></label>
                                <label><input type="radio" name="tadd1" value="효과"><span>효과</span></label>
                            </div>
                        </label>

                        <label class="question_row">
                            <div class="question"><span>전</span><span>화</span><span>번</span><span>호</span></div>
                            <div class="q_select">
                                <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" />
                            </div>
                        </label>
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
                            <li>개인정보 취급 위탁을 받는자 : (주)리스타, (주)테크랩스, (주)메타케어</li>
                            <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                            <br>
                            <li>개인정보 취급 위탁을 받는자 : (주)리팅랩스, (주)리팅부산, 리팅성형외과의원 서울점, 리팅성형외과의원 부산점</li>
                            <li>개인정보 취급 위탁을 하는 업무의 내용 : 이벤트, 전산관리 위탁</li>
                            <br>
                            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                        </ol>
                    </div>

                    <!-- 이름 출력 -->
                    <div class="printing_container">
                        <div class="printing_name_box">
                            <span class="printing_name_label">성명 :</span>
                            <span class="printing_name_result"></span> <!-- 이름 출력란 -->
                            <span class="printing_name_signiture">(인)</span>
                        </div>
                        <script>$('input[name="name"]').on("keyup change input", function () { $(".printing_name_result").text($('input[name="name"]').val()); });</script>
                    </div>

                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" /></div>
                </div>
            </div>
            <div class="description">
                <span>대상 : ${resVo.target}</span>
                <p id="event-period">이벤트 기간</p>
                <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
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
		//드래그, 우클릭 방지
		blockSourceView();

		initDate(); // 이벤트 기간
		getAgreementContent(); // 개인정보처리방침 자세히보기
	});

    $('input[name="agBox"]').change(function () {
        var printingNameSignature = $('.printing_name_signiture');
        if ($(this).is(':checked')) {
            printingNameSignature.addClass('active');
        } else {
            printingNameSignature.removeClass('active');
        }
    });

    //Submit
    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
        if($('input[name="name"]').val() == ""){
            alert("이름을 입력해주세요.");
            return false;
        }

		let tage = procForm.querySelector('input[name="tage"]:checked');
		if (!tage) {
			alert("나이를 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='age']").value = tage.value;
		}

        let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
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
			,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForms(procForm, required);
	}
</script>