<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
:root {
    --comments-padding: 1.8em;
    /* 신청자 현황 CSS */
    --common-border-radius: 0.7em;
    --color-pink: #f112ba;
}

* {
    margin: 0;
    padding: 0;
    letter-spacing: -0.04em;
    box-sizing: border-box;
    font-family: 'Pretendard', sans-serif;
}

body {
    font-size: 10px;
}

.video-area {position: relative;}
.video-area .video-img {position: absolute;top: 0;left: 0;}
/* 신청자 현황 CSS */
.comments_box {display: grid;grid-template-columns: 1.7fr 1fr;overflow: hidden;}
.comments_box .video-area {position: relative;}
.comments_box .video-area .video-img {position: absolute;top: 0;left: 0;}
.sheet {height: 63vw;max-height: 515px;overflow: hidden;border-bottom: 1.1em solid #f7f7f7;background-color: #fff;}
.sheet .cnt {padding: 1.8em var(--comments-padding);display: flex;align-items: center;justify-content: space-between;background-color: #f7f7f7;}
.sheet .cnt .cnt-text {font-size: 2.7em;font-weight: 600;}
.sheet .cnt .cnt-label {padding: 0.25em 0.8em;font-size: 1.9em;font-weight: 500;border-radius: 9999px;color: #fff;background-color: #616165;}
.comments {padding: 0;border: 0;}
.comments .box {height: 100%;}
.comments .box .list {width: 100%;padding: 0 var(--comments-padding);}
.subscribe .content {padding: 0.7em 0;font-size: 2.1em;border-bottom: 1px dotted #ccc;}
.subscribe .content div {margin-bottom: 0.1em;display: block;font-weight: 600;}
.subscribe .content span {font-weight: 500;color: #999;}
.form {padding: 6em 5em 10em;}
/* 질문 탭 CSS */
.form .question-container {margin-bottom: 5em;display: grid;gap: 6em;}
.form .question_box .question {margin-bottom: 3em;padding: 1em;display: grid;grid-template-columns: repeat(2, 1fr);border-radius: var(--common-border-radius);background-color: #f5f6fa;}
.form .question_box .question .question-item {padding: 1.8em 0;text-align: center;border-radius: var(--common-border-radius);}
.form .question_box .question .question-item .question-text {font-size: 3.8em;font-weight: 600;color: #999;}
.form .question_box .question .question-item.active {background-color: #fff;}
.form .question_box .question .question-item.active .question-text {color: var(--color-pink);}
/* 설문 셀렉 원 공통 CSS */
.form .question_box .q_select .select_label .sel-circle--outer {--circle-size: 3.7em;position: relative;padding: 0.3em;width: var(--circle-size);height: var(--circle-size);border-radius: 999px;border: 0.3em solid #999;}
.form .question_box .q_select .select_label .sel-circle--outer .sel-circle--inner {width: 100%;height: 100%;border-radius: 999px;background-color: #999;}
.form .question_box .q_select .select_label:has(.inp:checked) .sel-circle--outer {border-color: var(--color-pink);}
.form .question_box .q_select .select_label:has(.inp:checked) .sel-circle--outer .sel-circle--inner {background-color: var(--color-pink);}
.form .question_box .q_select {display: flex;align-items: center;justify-content: center;gap: 3em;}
.form .question_box .q_select .select_label {position: relative;display: flex;align-items: center;gap: 1.3em;}
.form .question_box .q_select .select_label .inp+.sel_item {text-align: left;}
.form .question_box .q_select .select_label .inp+.sel_item span {display: block;line-height: 1.1;font-size: 3.6em;font-weight: 600;color: #000;}
/* 설문 셀렉 박스 checked */
.form .question_box .q_select .select_label:has(.inp:checked) .inp+.sel_item span {color: var(--color-pink);}
/* input_box */
.form .input_box {display: grid;gap: 1em;}
.form .input_box .input_row {padding: 2.7em;width: 100%;border: 0.2em solid #ebecef;border-radius: var(--common-border-radius);background-color: #f9f9fb;}
.form .input_box .input_row .inp {font-size: 3.4em;text-align: center;}
.form .input_box .input_row .inp::placeholder {color: #aaa;}
.form .agBox {margin: 1.4em auto;font-size: 1.7em;width: 100%;}
.form .agreement {font-size: 1.9em;}
/* submit CSS */
.form .submit {margin: 0;padding: 0;}
.form .submit input[type="submit"] {padding: 0.6em 0;margin: 0 auto;width: 63%;font-size: 5em;font-weight: 600;border: none;border-radius: 9999px;cursor: pointer;color: #fff;background-color: #000;}
.description.bottom {padding: 1.4em 0;width: 100%;display: flex;gap: 1.4em;align-items: center;justify-content: center;font-size: 1.5em;font-weight: 500;color: #999;background-color: #f1f1f1;}

@media screen and (max-width: 768px) {
    body {
        font-size: 1.25vw;
    }

    .form .agBox {
        font-size: 2.8vw;
    }

    .form .agreement {
        font-size: 3vw;
    }
}
</style>
<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <!-- 신청 현황 -->
        <div class="comments_box">
            <div class="video-area">
                <video id="location" playsinline muted loop src="//static.resta.co.kr/event/v_${eventSeq}/250528.mp4" type="video/mp4"></video>
                <script>setTimeout(function () { $('#location').trigger('play'); }, 500);</script>
                <div class="video-img img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_video_top.png"></div>
            </div>
            <div class="sheet">
                <div class="cnt">
                    <span class="cnt-text">신청현황</span>
                    <span class="cnt-label">인기</span>
                </div>
                <!-- 신청자 현황 (접수중/접수완료) -->
                <div class="subscribe_bg">
                    <div class="subscribe" data-limit="10"></div>
                </div>
            </div>
        </div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" action="" accept-charset="utf-8">
            <div class="question-container">
                <div class="question_box">
                    <div class="question">
                        <div class="question-item active"><span class="question-text">희망부위</span></div>
                        <div class="question-item"><span class="question-text">나이대</span></div>
                    </div>
                    <div class="q_select">
                        <label class="select_label">
                            <div class="sel-circle--outer">
                                <div class="sel-circle--inner"></div>
                            </div>
                            <input type="radio" name="tadd1" class="inp" value="팔자주름">
                            <div class="sel_item"><span>팔자주름</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer">
                                <div class="sel-circle--inner"></div>
                            </div>
                            <input type="radio" name="tadd1" class="inp" value="이중턱">
                            <div class="sel_item"><span>이중턱</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer">
                                <div class="sel-circle--inner"></div>
                            </div>
                            <input type="radio" name="tadd1" class="inp" value="피부 처짐">
                            <div class="sel_item"><span>피부 처짐</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer">
                                <div class="sel-circle--inner"></div>
                            </div>
                            <input type="radio" name="tadd1" class="inp" value="기타">
                            <div class="sel_item"><span>기타</span></div>
                        </label>
                    </div>
                </div>

                <div class="question_box">
                    <div class="question">
                        <div class="question-item"><span class="question-text">희망부위</span></div>
                        <div class="question-item active"><span class="question-text">나이대</span></div>
                    </div>
                    <div class="q_select">
                        <label class="select_label">
                            <div class="sel-circle--outer">
                                <div class="sel-circle--inner"></div>
                            </div>
                            <input type="radio" name="tage" class="inp" value="30">
                            <div class="sel_item"><span>30대</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer">
                                <div class="sel-circle--inner"></div>
                            </div>
                            <input type="radio" name="tage" class="inp" value="40">
                            <div class="sel_item"><span>40대</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer">
                                <div class="sel-circle--inner"></div>
                            </div>
                            <input type="radio" name="tage" class="inp" value="50">
                            <div class="sel_item"><span>50대</span></div>
                        </label>
                        <label class="select_label">
                            <div class="sel-circle--outer">
                                <div class="sel-circle--inner"></div>
                            </div>
                            <input type="radio" name="tage" class="inp" value="60">
                            <div class="sel_item"><span>60대 이상</span></div>
                        </label>
                    </div>
                </div>
            </div>

            <div class="formContents">
                <div class="input_box">
                    <label class="input_row">
                        <input type="text" name="name" id="name" class="inp" required autocomplete="off" maxlength="10"
                            placeholder="이름" />
                    </label>
                    <label class="input_row">
                        <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11"
                            placeholder="연락처('-'없이)" />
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

                <div class="submit"><input type="submit" onclick="fnForm('form-1');" value="가격 알아보기" /></div>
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
        <div class="description bottom">
            <p id="event-period">이벤트 기간</p>
            <span>대상 : ${resVo.target}</span>
        </div>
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

		getComment(`${eventSeq}`); // 참여자 리스트 롤링
	});

    	// 댓글 더보기
	function returnComment(resultData, meoreData){
	    var today = new Date();   
	        var month = today.getMonth() + 1;
	        var dateNum;
	    $('.subscribe').each(function(idx,obj) {
	        var data = resultData;
	        
	        for(v in data) {
	            var html  = '<div class="content" data-id="'+ data[v].seq +'">';
	                html += '	<div class="msg">'+ '신청했습니다~!' +'</div>';
	                html += '	<span class="name">'+ data[v].name + ' | ' + data[v].phone +'</span>';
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

    // Submit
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

		let tage = procForm.querySelector('input[name="tage"]:checked');
		if (!tage) {
			alert("나이를 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='age']").value = tage.value;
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