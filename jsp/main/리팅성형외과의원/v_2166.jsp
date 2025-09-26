<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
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
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

:root {
    --main-font: 'Pretendard', sans-serif;
    --sub-font: 'Paperlogy', sans-serif;
}

body {
    font-size: 10px;
    font-family: var(--main-font);
}

.grid_box {display: grid;grid-template-columns: 1.7fr 1fr;overflow: hidden;}
.sheet {height: 63vw;max-height: 515px;overflow: hidden;background-color: #fff;}
.comments {padding: 0;border: 0px;}
.subscribe {height: 368px;}
.subscribe .content {font-size: 1.6em; border-bottom: 1px dotted #aaa;}
.subscribe .content span {width: 100% !important;text-align: left ; color: #999;}
.question_container {padding: 3.5em 3em;background: linear-gradient(-48deg, rgba(246, 240, 228, 1) 0%, rgba(210, 214, 251, 1) 44%, rgba(242, 199, 245, 1) 59%, rgba(245, 227, 251, 1) 86%);}
.question_container .question_wrapper {padding: 3.3em 2.5em;border-radius: 3em;background-color: #fff;}
.question_container .question_wrapper .ins_box {margin-bottom: 3em;gap: 0.8em;display: flex;align-items: center;justify-content: center;text-align: center;color: #000;font-family: var(--sub-font);}
.question_container .question_wrapper .ins_box .ins_txt .simple_txt {font-size: 3.5em;}
.question_container .question_wrapper .ins_box .ins_txt .sale_txt {font-size: 4.5em;}
.question_container .question_wrapper .ins_box .arrow {font-size: 4.2em;}
.question_container .question_wrapper .c_point {border-bottom: 0.05em solid #fd2bce;color: #fd2bce;}
.question_container .question_wrapper .question_box {padding: 4em 4em 4.6em;width: 100%;background: url("//static.resta.co.kr/event/v_${eventSeq}/bg_01.jpg") no-repeat;background-size: 100%;}
.question_container .question_wrapper .question_box .question {margin-bottom: 0.4em;padding-bottom: 0.3em;font-size: 4.3em;text-align: center;border-bottom: 1px dotted #fff;color: #fff;font-family: var(--sub-font);}
.question_container .question_wrapper .question_box .q_select {display: flex;justify-content: center;gap: 2.5em;}
.question_container .question_wrapper .question_box .q_select label {font-size: 2.9em;color: #fff;}
.form .formContents {padding: 3.5em 6em;}
.form .input_box {display: grid;grid-template-columns: repeat(2, 1fr);gap: 1em;}
.form .input_box .input_row:last-child {grid-column: 1/3;}
.form .input_box .input_row .inp {padding: 1em;width: 100%;text-align: center;font-size: 2.4em;border-radius: 0.4em;background-color: #f4f4f4;font-family: var(--main-font);}
.form .input_box .input_row .inp::placeholder {color: #999;}
.form .description {font-size: 1.6em;}
.form .description.top {margin-bottom: 1em;}
.form .description.bottom {margin-top: 1em;}
.form .agBox {margin: 1.3em auto;font-size: 1.6em;width: 100%;}
.form .agreement {font-size: 1.6em;}
.form .submit {padding: 0;}
.form .submit input[type="submit"] {cursor: pointer;padding: 0.3em 0;width: 100%;font-size: 5em;font-weight: 700;border: none;border-radius: 0.4em;color: #fff;background-color: #000;font-family: var(--sub-font);}
/* radio css */
.form input[type="radio"]+span {padding-left: 1.2em;}
.form input[type="radio"]+span:before {width: 0.8em;height: 0.8em;border: 0.1em solid #fff;}
.form input[type="radio"]+span:after {width: 1em;height: 0.5em;border-width: 0 0 0.2em 0.2em;border-color: #fff;}
@media screen and (max-width: 768px) {
    body {
        font-size: 1.25vw;
    }

    .form .agBox,
    .comments .box .list li {
        font-size: 2.7vw;
    }

    .form .description {
        font-size: 2.6vw;
    }

    .form .agreement {
        font-size: 3vw;
    }
}
</style>
<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_00.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.gif"></div>
        <div class="grid_box">
            <div class="container">
                <video id="location" playsinline muted loop
                    src="//static.resta.co.kr/event/v_${eventSeq}/241128.mp4" type="video/mp4"></video>
                <script>setTimeout(function () { $('#location').trigger('play'); }, 500);</script>
            </div>
            <div class="sheet">
                <div class="cnt img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.jpg">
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
            <div class="question_container">
                <div class="question_wrapper">
                    <div class="ins_box">
                        <div class="arrow">▼</div>
                        <div class="ins_txt">
                            <span class="simple_txt"><strong>간단 설문 참여해</strong> 주시면</span><br>
                            <span class="sale_txt"><strong class="c_point">할인가로 미니리프팅</strong> 해드려요</span>
                        </div>
                        <div class="arrow">▼</div>
                    </div>
                    <div class="question_box">
                        <div class="question"><strong>Q. 당신의 고민 사항</strong><span style="color: #e5c6ff;">은?</div>
                        <div class="q_select">
                            <label><input type="radio" name="tadd1" value="처진 피부"><span>처진 피부</span></label>
                            <label><input type="radio" name="tadd1" value="팔자주름"><span>팔자주름</span></label>
                            <label><input type="radio" name="tadd1" value="주름살"><span>주름살</span></label>
                            <label><input type="radio" name="tadd1" value="그외"><span>그외</span></label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="formContents">
                <div class="description top">
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를<br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                </div>
                <div class="input_box">
                    <label class="input_row">
                        <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름" />
                    </label>
                    <label class="input_row">
                        <input type="tel" name="age" id="age" class="inp" required autocomplete="off" maxlength="2"
                            placeholder="나이" />
                    </label>
                    <label class="input_row">
                        <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11"
                            placeholder="전화번호('-'없이)" />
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
                <div class="submit">
                    <input type="submit" value="가격 알아보기" onclick="fnForm('form-1');" />
                </div>

                <div class="description bottom">
                    <p id="event-period">이벤트 기간</p>
                    <span>대상 : ${resVo.target}</span>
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

    //Submit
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