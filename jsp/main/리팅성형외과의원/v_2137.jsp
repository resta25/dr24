<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
.grid_box {display: grid;grid-template-columns: 1.7fr 1fr;overflow: hidden;}
.sheet {height: 63vw;max-height: 515px;overflow: hidden;background-color: #fff;}
.comments {padding: 0;border: 0px;}
.comments .box {height: 100%;}
.form .question_container {padding: 0 4% 5%;background-color: #e8e3ee;}
.form .question_box {padding: 5% 4%;border-radius: 1em;border: 0.4em solid #ddcfed;background-color: #fff;}
.form .question_box:not(:last-child) {margin-bottom: 2%;}
.form .question_box img {width: 100%;}
.form .question_box .question {margin-bottom: 4%;}
.form .question_box .q_select {padding-left: 2%;display: grid;}
.form .question_box .q_select.half {grid-template-columns: repeat(2, 1fr);gap: 0.7em 0;}
.form .question_box .q_select.full {grid-template-columns: repeat(4, 1fr);}
.form .question_box .q_select label {font-size: 30px;}
.form .formContents {padding: 4% 0;}
/* 신청자 수 CSS */
.remaining-box {margin-top: 3%;display: flex;align-items: center;justify-content: center;text-align: center;gap: 0.5em;color: #000;}
.remaining-box .img_emoji {width: 6.5%;}
.remaining-box .count_box {font-size: 1.7em;font-weight: 600;}
.remaining-box .count_box #eventCnt {color: #ff0ffc;}
/* 이름 출력 */
.txtPrintBox {position: relative;padding-bottom: 6%;text-align: center;background-color: #fff;}
.txtPrintBox .nameResult {position: absolute;top: 19%;left: 12%;width: 17%;overflow: hidden;font-size: 24px;font-weight: 600;}
.txtPrintBox .namePrint {width: 100%;}

@media screen and (max-width: 768px) {
    .form .question_box .q_select label {font-size: 4vw;}
    .remaining-box .count_box {font-size: 4vw;}
    /* 신청자 수 CSS */
    .txtPrintBox .nameResult {font-size: 3vw;}
    /* 이름 출력 */
}
</style>
<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
        <div class="grid_box">
            <div class="container">
                <video id="location" playsinline muted loop
                    src="//static.resta.co.kr/event/v_${eventSeq}/231218.mp4" type="video/mp4"></video>
                <script>setTimeout(function () { $('#location').trigger('play'); }, 500);</script>
            </div>
            <div class="sheet">
                <div class="cnt img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png">
                </div>
                <!-- 신청자 현황 (접수중/접수완료) -->
                <div class="subscribe_bg">
                    <div class="subscribe" data-limit="10"></div>
                </div>
            </div>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" action="" accept-charset="utf-8">
            <div class="question_container">
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png">
                    </div>
                    <div class="q_select half">
                        <label><input type="checkbox" name="tadd1[]" value="팔자주름"><span>팔자주름</span></label>
                        <label><input type="checkbox" name="tadd1[]" value="피부 처짐"><span>피부 처짐</span></label>
                        <label><input type="checkbox" name="tadd1[]" value="이중턱"><span>이중턱</span></label>
                        <label><input type="checkbox" name="tadd1[]" value="처진 턱선"><span>처진 턱선</span></label>
                    </div>
                </div>

                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png">
                    </div>
                    <div class="q_select full">
                        <label><input type="radio" name="tage" value="30"><span>30대</span></label>
                        <label><input type="radio" name="tage" value="40"><span>40대</span></label>
                        <label><input type="radio" name="tage" value="50"><span>50대</span></label>
                        <label><input type="radio" name="tage" value="60"><span>60대</span></label>
                    </div>
                </div>
            </div>

            <div class="formContents">
                <div class="description top">
                    <p id="event-period">이벤트 기간</p>
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                </div>
                <div class="formGroup">
                    <div class="table_box rowBorder">
                        <table>
                            <tr>
                                <th><img src="//dpbfzmyoddjo28320440.gcdn.ntruss.com/label/name_01.png"></th>
                                <td><input type="text" name="name" id="name" class="inp" required autocomplete="off" /></td>
                            </tr>
                            <tr>
                                <th><img src="//dpbfzmyoddjo28320440.gcdn.ntruss.com/label/phone_01.png"></th>
                                <td><input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" /></td>
                            </tr>
                        </table>
                    </div>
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
                <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" /></div>
                <div class="description">
                    <span>대상 : ${resVo.target}</span>
                </div>
                <div class="remaining-box">
                    <div class="img-area img_emoji"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_emoji.png"></div>
                    <div class="count_box">
                        <span id="eventCnt"></span>명이 참여했습니다.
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
        <!-- 이름 출력 -->
        <div class="txtPrintBox">
            <div class="nameResult"></div>
            <img class="namePrint" src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg">
            <script>$('input[name="name"]').keyup(function () { $(".nameResult").text($('input[name="name"]').val()); });</script>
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
		
		initDate();
		eventCount(`${eventSeq}`);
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
			alert("연령을 선택해주세요.");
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