<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
body {
    font-size: 10px;
}
:root {
    --main-bg: #fff2fc;
    --select-gap: 0.8em;
    --color-black: #000;
    --color-pink: #ff00c6;
    --color-yellow: #fcff00;
}
#wrap, .form {background-color: #fff;}
.main_content_box {margin: 0 auto; padding: 4% 2.5% 3%; width: 91%; border-radius: 1.5em; background-color: var(--main-bg);}
video {width: 100%;}
.grid_box {display: grid; grid-template-columns: 1.7fr 1fr; overflow: hidden;}
.sheet {height: 63vw; max-height: 515px; overflow: hidden; background-color: #fff;}
.comments {border: 0px;}
.subscribe {height: 368px;}
.subscribe .content {font-size: 1.6em; border-bottom: 1px dotted #aaa;}
.subscribe .content span {width: 100% !important;text-align: left ; color: #999;}

/* 공통 라벨 */
.label_box {margin-bottom: 2.5em;display: flex;justify-content: center;align-items: center;letter-spacing: -1px;}
.label_box .label_content {padding: 0.3em 0 0.35em;width: 7.5em;text-align: center;border-radius: 99em;font-size: 2.3em;font-weight: 500;color: #fff;background-color: var(--color-black);}
.label_box {z-index: 1;position: relative;}
.label_box::after {z-index: -1;position: absolute;display: block;content: '';width: 100%;height: 1px;background-color: var(--color-black)}

/* input_box */
.input_box {margin: 8% 0;display: grid;grid-template-columns: repeat(2, 1fr);align-items: center;gap: 1em;}
.input_box .input_row .inp {display: block;text-align: center;font-size: 2em;background: transparent;}
.input_box .input_row .inp::placeholder {color: #999;}

/* select - custom_sels */
.form .question_box .q_select.custom_sels {padding: 3% 4% 9%;display: grid;gap: var(--select-gap);}
.form .question_box .q_select.custom_sels .q_row {display: grid;grid-template-columns: repeat(4, 1fr);align-items: center;gap: var(--select-gap);}
.form .question_box .q_select.custom_sels label {position: relative;display: block;width: 100%;}
.form .question_box .q_select.custom_sels label .inp::after {display: none;content: '';position: absolute;top: 50%;left: 50%;transform: translate(-50%, -50%);}
.form .question_box .q_select.custom_sels label .inp+.sel_item {padding: 0.4em 0 0.5em;display: block;appearance: none;position: relative;letter-spacing: -0.04em;text-align: center;font-size: 2.2em;font-weight: 500;border-radius: 99em;color: #fff;background-color: var(--color-black);}

/* 셀렉 박스 기본 */
.form .question_box .q_select.custom_sels label .inp:checked+.sel_item {color: #fff;background-color: var(--color-pink);}

/* 셀렉 박스 checked */
/* select - text_sels */
.form .question_box .q_select.text_sels {text-align: center;}
.form .question_box .q_select.text_sels label {font-size: 2.6em;}
.form .question_box .q_select.text_sels label:not(:last-child) {margin-right: 0.8em;}

/* 체크한 셀렉 출력 css */
.sel_result_box {margin-bottom: 8%;display: flex;justify-content: center;flex-wrap: wrap;gap: 0.5em 2em;padding: 2.4em 1.5em;text-align: center;border: 1em solid var(--color-pink);border-radius: 1em;background: linear-gradient(90deg, rgba(0, 0, 0, 1) 0%, rgba(117, 0, 91, 1) 50%, rgba(0, 0, 0, 1) 100%);}
.sel_result_box .sel_result_item {position: relative;font-size: 2.6em;font-weight: 600;color: var(--color-yellow);}
.sel_result_box .sel_result_item:empty::before {display: block;width: 100%;content: '-';}

/* radio buttom custom */
.form input[type="radio"]+span:before {width: 0.8em;height: 0.8em;}
.form input[type="radio"]+span {padding-left: 1.2em;}
.form input[type="radio"]+span:after {width: 0.95em;height: 0.4em;border-width: 0 0 0.18em 0.18em;}
.form input[type="checkbox"]+span:before,
.form input[type="radio"]+span:before {border: 2px solid var(--color-black);}
.form .agBox {margin: 0 auto 1.5%;width: 100%;font-size: 1.3em;}
.form .description {font-size: 1.6em;}
.form .description.top {margin: 3% auto 0;}
.form .description.bottom {margin: 2% auto;}
.form .agreement {font-size: 1.6em;}
.form .submit input[type="image"] {width: 100%;}

@media screen and (max-width: 768px) {
    body {
        font-size: 1.5vw;
    }

    .comments .box {
        height: 43.5vw
    }
}
</style>

<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="grid_box">
            <div class="container">
                <video id="location" playsinline="true" muted="true" loop="" src="//static.resta.co.kr/event/v_${eventSeq}/240725.mp4" type="video/mp4" crossorigin="anonymous" webkit-playsinline="true"></video>
                <script>setTimeout(function () { $('#location').trigger('play'); }, 500);</script>
            </div>
            <div class="sheet">
                <div class="cnt img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png">
                </div>
                <!-- 신청자 현황 (접수중/접수완료) -->
                <div class="subscribe_bg">
                    <div class="subscribe" data-limit="10"></div>
                </div>
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.png">
                </div>
            </div>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" action="" accept-charset="utf-8">
            <div class="main_content_box">
                <div class="question_box">
                    <div class="q_select custom_sels">
                        <div class="q_row">
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="가격">
                                <div class="sel_item">가격</div>
                            </label>
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="맞춤 리프팅">
                                <div class="sel_item">맞춤 리프팅</div>
                            </label>
                        </div>
                        <div class="q_row">
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="처진 피부">
                                <div class="sel_item">처진 피부</div>
                            </label>
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="얼굴 주름">
                                <div class="sel_item">얼굴 주름</div>
                            </label>
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="이중턱">
                                <div class="sel_item">이중턱</div>
                            </label>
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="팔자주름">
                                <div class="sel_item">팔자주름</div>
                            </label>
                        </div>
                        <div class="q_row">
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="재생관리">
                                <div class="sel_item">재생관리</div>
                            </label>
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="흉터 관리">
                                <div class="sel_item">흉터 관리</div>
                            </label>
                        </div>
                        <div class="q_row">
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="빠른 회복">
                                <div class="sel_item">빠른 회복</div>
                            </label>
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="붓기 관리">
                                <div class="sel_item">붓기 관리</div>
                            </label>
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="최소 절개">
                                <div class="sel_item">최소 절개</div>
                            </label>
                            <label><input type="checkbox" class="inp" name="tadd1[]" value="첨단장비">
                                <div class="sel_item">첨단장비</div>
                            </label>
                        </div>
                    </div>
                </div>

                <div class="sel_result_box">
                    <div class="sel_result_item"></div>
                </div>

                <div class="question_box">
                    <div class="question label_box"><span class="label_content">연령대</span></div>
                    <div class="q_select text_sels">
                        <!-- <label><input type="radio" name="age" value="20"><span>20대</span></label> -->
                        <label><input type="radio" name="tage" value="30"><span>30대</span></label>
                        <label><input type="radio" name="tage" value="40"><span>40대</span></label>
                        <label><input type="radio" name="tage" value="50"><span>50대</span></label>
                        <label><input type="radio" name="tage" value="60"><span>60대</span></label>
                    </div>
                </div>

                <div class="formContents">
                    <div class="input_box">
                        <label class="input_row">
                            <div class="label_box"><span class="label_content">이름</span></div>
                            <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름을 입력해 주세요">
                        </label>
                        <label class="input_row">
                            <div class="label_box"><span class="label_content">연락처</span></div>
                            <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해 주세요">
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
                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
                    <div class="description top">
                        <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    </div>
                </div>
            </div>

            <div class="description bottom">
                <p id="event-period">이벤트 기간</p>
                <span>대상 : ${resVo.target}</span>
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

    document.addEventListener("DOMContentLoaded", function () {
        var checkboxes = document.querySelectorAll('.q_select .inp');
        var resultBox = document.querySelector('.sel_result_box');

        checkboxes.forEach(function (checkbox) {
            checkbox.addEventListener('change', function () {
                updateResult();
            });
        });

        function updateResult() {
            var selectedValues = [];
            checkboxes.forEach(function (checkbox) {
                if (checkbox.checked) {
                    selectedValues.push('#' + checkbox.value);
                }
            });

            resultBox.innerHTML = '';

            selectedValues.forEach(function (value) {
                var resultItem = document.createElement('span');
                resultItem.classList.add('sel_result_item');
                resultItem.textContent = value;
                resultBox.appendChild(resultItem);
            });
        }
    });


    //Submit
    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		let checkedValues;
		checkedValues = $('#' + formId + ' input[name="tadd1[]"]:checked').map(function() {
			return $(this).val();
		}).get();
		
		if (!checkedValues.length >= 1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = checkedValues;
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