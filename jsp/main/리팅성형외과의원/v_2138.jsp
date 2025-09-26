<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
:root {
    --main-bg: #ccd6ff;
    --main-grid: 2.5em;

    --font-size-question: 4em;
    --font-size-input: 3em;

    --c-pink: #ff3bb3;
    --c-gray: #ccc;
}

* {
    letter-spacing: -0.03em;
    box-sizing: border-box;
    font-family: 'Pretendard-Regular', sans-serif;
}

body {font-size: 10px;}
.c_pink {color: var(--c-pink);}
.font-weight {font-weight: 500;}
#wrap {background-color: var(--main-bg);}
.form {margin-top: -8em;padding: 0 calc(var(--main-grid)) 6em;position: relative;background-color: transparent;}
.form #form-1 {padding: 4em calc(var(--main-grid));border-radius: 2.5em;background-color: #fff;box-shadow: 0px 20px 30px rgba(0, 45, 228, 0.12);}
.question_container img {width: 100%;}
.question_container .question {margin-bottom: 0.8em;display: flex;gap: 0.4em;align-items: baseline;justify-content: center;font-size: var(--font-size-question);font-weight: 700;}
.question_container .q_select {display: grid;grid-template-columns: repeat(2, 1fr);gap: 1.7em;}
.question_container .q_select label {z-index: 2;overflow: hidden;display: block;position: relative;}
/* 비디오 */
.question_container .video_container {overflow: hidden;position: relative;border-radius: 2em;border: 0.4em solid #eee;}
.question_container .video_container.active {border-color: var(--c-pink);}
.question_container .video_container .contents_box {position: absolute;top: 0;left: 0;width: 100%;height: 100%;overflow: hidden;}
.question_container .video_container .contents_box video {z-index: 1;scale: 1.01;position: relative;display: block;width: 100%;height: 100%}
.form .formContents {margin: 4em auto 3.5em;padding: 3.5em 0;border-top: 0.25em dashed #ddd;border-bottom: 0.25em dashed #ddd;}
/* 설문 셀렉 원 CSS */
.form .q_select .select_label .sel-circle--outer {--circle-size: 2.8em;position: relative;padding: 0.3em;width: var(--circle-size);height: var(--circle-size);border-radius: 999px;border: 0.25em solid var(--c-gray);}
.form .q_select .select_label .sel-circle--outer .sel-circle--inner {width: 100%;height: 100%;border-radius: 999px;background-color: var(--c-gray);}
.form .q_select .select_label:has(.inp:checked) .sel-circle--outer {border-color: var(--c-pink);}
.form .q_select .select_label:has(.inp:checked) .sel-circle--outer .sel-circle--inner {background-color: var(--c-pink);}
/* 설문 (연령) CSS */
.form .input_box .q_select {display: flex;align-items: center;gap: 2em;}
.form .input_box .q_select .select_label {position: relative;display: flex;align-items: center;justify-content: space-between;gap: 0.8em;}
.form .input_box .q_select .select_label .inp+.sel_item span {display: block;line-height: 1.1;font-size: 3em;font-weight: 600;color: #000;}
/* 설문 (연령) checked */
.form .input_box .q_select .select_label:has(.inp:checked) {border-color: var(--c-pink);}
.form .input_box .q_select .select_label .inp:checked+.sel_item span {color: var(--c-pink);}
/* input_box */
.form .input_box {display: grid;gap: 1em;}
.form .input_box .input_row {padding: 2em calc(var(--main-grid) + 0.5em);display: grid;grid-template-columns: 11em 1fr;gap: 2em;border-radius: 1em;border: 0.25em solid #000;background-color: #fff;}
.form .input_box .input_row .input_info {position: relative;display: flex;align-items: center;justify-content: space-between;font-size: var(--font-size-input);font-weight: 700;color: #000;}
.form .input_box .input_row .inp {font-size: var(--font-size-input);}
.form .input_box .input_row .inp::placeholder {color: #ccc;}
.form .description.top {margin-bottom: 1em;font-size: 1.6em;}
.form .agBox {margin: 1em auto;width: 100%;font-size: 1.6em;}
.form .agreement {font-size: 1.6em;}
/* submit CSS */
.form .submit {margin: 0;padding: 0;}
.form .submit input[type="submit"] {padding: 0.48em 0;width: 76%;font-size: 4.9em;font-weight: 600;border: none;border-radius: 9999px;color: #fff;background-color: var(--c-pink);}
.description.bottom {padding: 1em 0;display: flex;gap: 3%;align-items: center;justify-content: center;font-size: 1.5em;font-weight: 500;color: #777;background-color: #eee;}
/* 이름 출력 CSS */
.name-display {border: 0.25em solid var(--c-pink);}
.name-display .name-display__inner {padding: 2em calc(var(--main-grid) - 0.5em);width: 100%;border-radius: 1em;background-color: #fff;}
.name-display .name-display__inner .name-display__text {display: flex;align-items: center;justify-content: center;gap: 0.3em;font-size: 2.74em;font-weight: 700;}
.name-display .name-display__inner .name-display__text .name-result {padding: 0.55em;width: 6em;height: 2.1em;text-align: center;font-size: 1em;border-radius: 0.2em;overflow: hidden;background-color: #f1f1f1;}
.name-display .name-display__inner .name-display__text .name-underline {width: 5em;height: 0.9em;border-bottom: 0.07em solid #000;}
@media screen and (max-width: 768px) {
    body {
        font-size: 1.25vw;
    }

    .form .agBox,
    .form .description.top {
        font-size: 2.8vw;
    }

    .form .agreement {
        font-size: 3vw;
    }

    .description.bottom {
        font-size: 2.4vw;
    }

    .name-display .name-display__inner .name-display__text {
        font-size: 3.3vw;
    }
}
</style>
<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_00.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" action="" accept-charset="utf-8">
            <div class="question_container">
                <div class="question">
                    <span class="arrow">▼</span>
                    <span class="q_sel_txt"><span class="c_pink">고민 부위</span><span class="font-weight">(현재 상태)</span>를
                        <span class="c_pink">선택</span>하세요.</span>
                    <span class="arrow">▼</span>
                </div>

                <div class="q_select">
                    <div class="video_container">
                        <label>
                            <input type="radio" name="tadd1" value="눈가주름">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png">
                        </label>
                        <div class="contents_box">
                            <video class="location" playsinline="" muted="" loop=""
                                src="//static.resta.co.kr/event/v_${eventSeq}/select_01.mp4"
                                type="video/mp4"></video>
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_on.png">
                        </div>
                    </div>

                    <div class="video_container">
                        <label>
                            <input type="radio" name="tadd1" value="팔자주름">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png">
                        </label>
                        <div class="contents_box">
                            <video class="location" playsinline="" muted="" loop=""
                                src="//static.resta.co.kr/event/v_${eventSeq}/select_02.mp4"
                                type="video/mp4"></video>
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_on.png">
                        </div>
                    </div>

                    <div class="video_container">
                        <label>
                            <input type="radio" name="tadd1" value="처진 볼살">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png">
                        </label>
                        <div class="contents_box">
                            <video class="location" playsinline="" muted="" loop=""
                                src="//static.resta.co.kr/event/v_${eventSeq}/select_03.mp4"
                                type="video/mp4"></video>
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_on.png">
                        </div>
                    </div>

                    <div class="video_container">
                        <label><input type="radio" name="tadd1" value="얼굴 전체라인">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png">
                        </label>
                        <div class="contents_box">
                            <video class="location" playsinline="" muted="" loop=""
                                src="//static.resta.co.kr/event/v_${eventSeq}/select_04.mp4"
                                type="video/mp4"></video>
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_on.png">
                        </div>
                    </div>
                </div>
            </div>

            <div class="formContents">
                <div class="description top">
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                </div>

                <div class="input_box">
                    <div class="input_row">
                        <div class="input_info"><span>연</span><span>령</span></div>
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
                                <div class="sel_item"><span>60대</span></div>
                            </label>
                        </div>
                    </div>
                    <label class="input_row">
                        <div class="input_info"><span>이</span><span>름</span></div>
                        <input type="text" name="name" id="name" class="inp" required autocomplete="off" maxlength="8"
                            placeholder="이름을 입력해주세요." />
                    </label>
                    <label class="input_row">
                        <div class="input_info"><span>전</span><span>화</span><span>번</span><span>호</span></div>
                        <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11"
                            placeholder="'-'없이 입력해주세요." />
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

            <!-- 이름 출력 -->
            <div class="name-display">
                <div class="name-display__inner">
                    <div class="name-display__text">
                        <span id="name-result" class="name-result"></span>
                        <span>님의</span>
                        <div>
                            <span class="c_pink">미니리프팅 비용</span><span>은</span>
                        </div>
                        <div class="name-underline"></div>
                        <span>원 입니다.</span>
                    </div>
                </div>
                <script>$('input[name="name"]').on('keyup change input', function () { $("#name-result").text($('input[name="name"]').val()); });</script>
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
            <div id="event-period">이벤트 기간</div>
            <div>대상 : ${resVo.target}</div>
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
	});
	
    //설문 on/off
    $('input[name*="tadd"]').bind('click', function(){
        $('.video_container').removeClass('active');
        $('.location').each(function () {
            this.pause();
            this.currentTime = 0; // 비디오 재시작을 위해 시간 초기화
        });

        // 클릭된 비디오 활성화
        $(this).closest('.video_container').addClass('active');
        let video = $(this).closest('.video_container').find('.location')[0];

        if (video) {
            video.play(); // 비디오 재생
        }

        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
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
