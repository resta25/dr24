<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
* {
    box-sizing: border-box;
}

body {
    font-size: 10px;
}

video {
    width: 100%;
    display: block;
}

.page:not(.page[data-value="1"]) {display: none;}
.page .page_wrapper {padding: 0em 2.5em 8em;}
.page[data-value="1"] .page_wrapper {background: url("//static.resta.co.kr/event/v_${eventSeq}/bg_01.jpg") no-repeat;background-size: 100%;}
.page[data-value="2"] .page_wrapper {padding-top: 3em;background-color: #f4e3ed;}
.page .page_wrapper .inner_box {padding: 5em 3.5em;border-radius: 2.5em;}
.page[data-value="1"] .page_wrapper .inner_box {border: 0.3em solid #fff;background-color: rgba(255, 255, 255, 0.8);}
.page[data-value="2"] .page_wrapper .inner_box {background-color: #fff;box-shadow: 0px 20px 30px rgba(72, 21, 52, 0.1);}
.page .page_wrapper .inner_box .txt_img {padding: 0 10em 4em;}
/* 다음 버튼 */
.next_btn img {cursor: pointer;width: 100%;}
/* 신청 현황 섹션 */
.comments_container {display: grid;grid-template-columns: 1.7fr 1fr;overflow: hidden;}
.sheet {height: 63vw;max-height: 515px;overflow: hidden;background-color: #fff;}
.comments {border: 0px;}
.subscribe {height: 368px;}
.subscribe .content {font-size: 1.6em; border-bottom: 1px dotted #aaa;}
.subscribe .content span {width: 100% !important;text-align: left ; color: #999;}
.ins_box {padding: 0.8em;font-size: 2.7em;font-weight: 600;text-align: center;letter-spacing: -0.04em;color: #fff;background-color: #481534;}
.ins_box .c_point {color: #ffacdf;}
/* select - custom_sels */
.form .question_box .question {margin: 0 auto 3.5em;width: 87%;}
.form .question_box .question img {width: 100%;}
.form .question_box .q_select {display: grid;gap: 0.7em;grid-template-columns: repeat(4, 1fr);align-items: center;}
.form .question_box .q_select.custom_sels label {position: relative;display: block;width: 100%;height: 100%;}
.form .question_box .q_select.custom_sels label .inp+.sel_item {padding: 1.7em 0;display: block;appearance: none;position: relative;letter-spacing: -0.04em;text-align: center;font-size: 3.2em;font-weight: 700;border-radius: 0.3em;border: 0.1em solid #000;color: #000;background-color: #eee;}
/* 셀렉 박스 기본 */
.form .question_box .q_select.custom_sels label .inp:checked+.sel_item {border-color: #ff22a9;background-color: #ffe9f6;}
/* 셀렉 박스 checked */

/* input_box */
.form .input_box {padding: 3em 0 0;display: grid;grid-template-columns: repeat(2, 1fr);gap: 1em;}
.form .input_box .input_row:last-child {grid-column: 1/3;}
.form .input_box .input_row .inp {padding: 0.9em;width: 100%;text-align: center;font-size: 2.8em;border-radius: 0.3em;border: 1px solid #eee;background-color: #f8f8f8;}
.form .input_box .input_row .inp::placeholder {color: #999;}
.form .agBox {margin: 1em auto;width: 100%;font-size: 1.6em;}
.form .submit {padding: 0;}
.form .submit input[type="image"] {width: 68%;}
.form input[type="checkbox"]+span:before {border: 1px solid #000;}
.description.bottom {padding: 0.8em 0;display: flex;gap: 3%;align-items: center;justify-content: center;font-size: 1.5em;font-weight: 500;background-color: #eee;}
/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 90%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 4% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (max-width: 768px) {
    body {
        font-size: 1.25vw;
    }
}
</style>
<div class="overlay"></div>
<div class="agreeModalBox">
	<div class="closeBtn">X</div>          
	<div class="newAgreement">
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
</div>
<div id="wrap">
    <div class="form">
        <form id="form-1" method="POST" action="" accept-charset="utf-8">
            <section class="page" data-value="1">
                <div class="container">
                    <div class="img-area">
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_00.jpg">
                    </div>
                    <div class="img-area">
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg">
                    </div>
                </div>

                <div class="page_wrapper">
                    <div class="inner_box">
                        <div class="container">
                            <div class="txt_img img-area">
                                <img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png">
                            </div>
                        </div>

                        <div class="next_btn">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/next_btn.png" onclick="goToNextPage(1);">
                        </div>
                    </div>
                </div>
            </section>

            <section class="page" data-value="2">
                <div class="comments_container">
                    <div class="video_box">
                        <video id="location" playsinline muted loop
                            src="//static.resta.co.kr/event/v_${eventSeq}/241024.mp4"
                            type="video/mp4"></video>
                        <script>setTimeout(function () { $('#location').trigger('play'); }, 500);</script>
                    </div>

                    <div class="sheet">
                        <div class="img-area">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.jpg">
                        </div>
                        <!-- 신청자 현황 (접수중/접수완료) -->
                        <div class="subscribe_bg">
                            <div class="subscribe" data-limit="10"></div>
                        </div>
                    </div>
                </div>

                <div class="ins_box">간단 설문 참여해 주시면 <span class="c_point">할인된 가격</span>으로 <span
                        class="c_point">미니리프팅</span> 해드려요! </div>

                <div class="page_wrapper">
                    <div class="inner_box">
                        <div class="question_box">
                            <div class="question">
                                <div class="question"><img
                                        src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                            </div>
                            <div class="q_select custom_sels">
                                <label><input type="radio" class="inp" name="tadd1" value="처진 피부">
                                    <div class="sel_item">처진 피부</div>
                                </label>
                                <label><input type="radio" class="inp" name="tadd1" value="이중턱">
                                    <div class="sel_item">이중턱</div>
                                </label>
                                <label><input type="radio" class="inp" name="tadd1" value="주름살">
                                    <div class="sel_item">주름살</div>
                                </label>
                                <label><input type="radio" class="inp" name="tadd1" value="팔자주름">
                                    <div class="sel_item">팔자주름</div>
                                </label>
                            </div>
                        </div>

                        <div class="input_box">
                            <label class="input_row">
                                <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름" />
                            </label>
                            <label class="input_row">
                                <input type="tel" name="age" id="age" class="inp" required autocomplete="off" maxlength="2" placeholder="나이" />
                            </label>
                            <label class="input_row">
                                <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="전화번호('-'없이)" />
                            </label>
                        </div>

                        <div class="agBox">
                            <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                        </div>

                        <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" /></div>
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


    // 페이지 이동 함수
    function goToNextPage(pageNum) {
        $("[data-value=\"" + pageNum + "\"]").fadeOut(function () {
            $("[data-value=\"" + (pageNum + 1) + "\"]").fadeIn();
        });
    }

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
    });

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