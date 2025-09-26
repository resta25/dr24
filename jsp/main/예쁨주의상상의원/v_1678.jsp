<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
.hide{display:none;}
#wrap {background: #f0f0f0; font-family: 'noto sans kr'; max-width: 600px; height: 100vh; overflow: hidden;}
/* #wrap .formContents {position: static;} */
.form {background: transparent; height: 100%;}
.point {font-weight: 700; font-size: 115%; font-style: normal;}
/* .container {position: absolute; bottom: 0;} */
#form-subscribe, .formContents {height: 100%;}
.formContents {display: flex; flex-direction: column;}
section {flex-grow: 1;}

/* page-1 */
.page_inner {padding: 2% 7% 5%;}
.page_inner .text_box {padding: 4% 0; border: solid 0.7px #000; background-color: #fff; text-align: center; font-size: 156%; letter-spacing: -1px;}
.page_inner .text_box p {padding: 0; margin: 0;}
.page_inner .text_box .benefit {font-weight: 700;}
.page_inner .text_box .desc {}
.page_inner .next {margin: 5% auto 0; width: 80%;}

/* page-2  */
#page-2 .page_inner .text_box .desc {font-weight: 700;}
.page_inner .text_box .text {width: 40%; margin: 3% auto;}
.page_inner .text_box .text img {width: 100%;}
#page-2 .page_inner .text_box .desc:not(:last-child) {margin-bottom: 1%;}

/* page-3 */
.question_box {padding: 2% 0; border: solid 0.7px #000; background-color: #fff; text-align: center; font-size: 156%; letter-spacing: -1px;}
.question_box .question {width: 55%; margin: 3% auto;}
.question_box .question img {width: 100%;}
.question_box .q_select {display: flex; flex-flow: row wrap; justify-content: center; gap: 4%;}
.question_box .q_select label {font-size: 100%;}
.form input[type="radio"] + span:before {border-radius: 0;}

/* page-4 */
#page-4 .text {width: 50%; margin: 3% auto;}
.form .table_box {width: 85%; padding: 0;}
.table_box .user_row {display: flex; margin-bottom: 2%; gap: 2%;}
.table_box .user_info {display: flex; flex-flow: column; background: #e1e1e1; border-radius: 0.5rem; width: 100%;}
.table_box .user_info .title {font-size: 100%; font-weight: 700; padding: 5% 0 0 5%;}
.table_box .user_info input{padding: 3% 5%; font-size: 100%;}
.table_box .user_info.phone .title {padding: 2% 0 0 2%;}
.table_box .user_info.phone input {padding: 3% 2%; font-size: 100%;}

.form .submit {margin: 2% auto; width: 60%; padding: 0;}
.form .submit input[type="image"] {width: 100%;}
.form .agBox {text-align: left;}
.form .agBox label ~ label {margin-top: 5px;}

/* 안심문구, 대상, 이벤트기간 */
.form .description {padding: 2% 0;}
.form .description p,
.form .description .ad_txt,
.form .description span {font-size: 70%; font-weight: normal; padding: 0;}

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

.full-height {height: calc(var(--vh, 1vh) * 100); height: 100dvh;}

@media screen and (max-width: 430px) {
    .page_inner .text_box {font-size: 120%;}
    .question_box .q_select  {}
    .question_box .q_select label {font-size: 75%;}
    .table_box .user_info.phone .title {padding: 2% 0 0 2%;}
    .table_box .user_info input {padding: 2% 5%;}
    .form .submit {padding: 0;}
}

@media screen and (max-width: 395px) {
        /* .question_box .q_select  {padding-left: 14%;} */
}

</style>
<div id="wrap">
	<div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">
        
        <div class="formContents full-height">
            <section class="page section01" id="page-1">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                <div class="page_inner">
                    <div class="text_box">
                        <p class="benefit">[혜택 사항 안내]</p>
                        <p class="desc"><b>1.</b>부위 상관없이 <em class="point">맞춤</em> 다이어트</p>
                        <p class="desc"><b>2.</b>체험가 <em class="point">29만원</em> 적용</p>
                        <p class="desc"><b>3.부위 상관없이 용량 무제한!</b></p>
                    </div>
                    <div class="next img-area"  onclick="pageFuc(1,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_01.png"></div>
                </div>
            </section>

            <section class="page hide section02" id="page-2">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
                <div class="page_inner">
                    <div class="text_box">
                        <p class="text"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></p>
                        <p class="desc">※ 운동할 시간도 없고 하기 싫은 분</p>
                        <p class="desc">※ 굶어서 빼는 거 정말 못하시는 분</p>
                        <p class="desc">※ 마른 비만이든 고도비만이든 상관없이</p>
                        <p class="desc">※ 쉽게 빼고 라인까지 만들고 싶은 분</p>
                    </div>
                    <div class="next img-area"  onclick="pageFuc(2,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_02.png"></div>
                </div>
            </section>

            <section class="page hide section03" id="page-3">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
                <div class="page_inner">
                    <div class="question_box">
                        <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.png"></div>
                        <div class="q_select">
                            <label><input type="radio" name="tadd1" value="팔뚝"><span>팔뚝</span></label>
                            <label><input type="radio" name="tadd1" value="뱃살"><span>뱃살</span></label>
                            <label><input type="radio" name="tadd1" value="허벅지"><span>허벅지</span></label>
                            <label><input type="radio" name="tadd1" value="전체"><span>전체</span></label>
                        </div>
                    </div>
                    <div class="next img-area"  onclick="pageFuc(3,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_02.png"></div>
                </div>
            </section>

            <section class="page hide section04" id="page-4">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                <div class="formGroup">
                    <div class="img-area text"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_03.png"></div>
                    <div class="table_box">
                        <div class="user_row">
                            <div class="user_info">
                                <span class="title">이름</span>
                                <input type="text" id="name" name="name" class="inp" required="" autocomplete="off" placeholder="이름">
                            </div>
                            <div class="user_info">
                                <span class="title">나이</span>
                                <input type="tel" id="age" name="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                            </div>
                        </div>
                        <div class="user_info phone">
                            <span class="title">전화번호</span>
                            <input type="tel" id="phone" name="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호">
                        </div>
                    </div>

                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_04.png"></div>

                    <div class="agreementContent2" id="agreementContent7"></div>

                    <div class="description">
                        <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                        <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                        <span>대상 :  ${resVo.target}</span>
                    </div>
                </div>
            </section>
            
            <div class="container">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>	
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
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function () {
	    initDate();/* 기간항목 start */
	    blockSourceView();//드래그, 우클릭 방지
		
	    agreementContent7();
	})
	
    function setRealHeight() {
        const realHeight = window.visualViewport?.height || window.innerHeight;
        const vh = realHeight * 0.01;
        document.documentElement.style.setProperty('--vh', `${vh}px`);
    }

    window.addEventListener('DOMContentLoaded', setRealHeight);
    window.visualViewport?.addEventListener('resize', setRealHeight);
    window.addEventListener('resize', setRealHeight);

    // 버튼 페이지 이동 함수 (다음)
    function pageFuc(num, obj) {
        // 선택된 라디오 버튼 확인 (section03 페이지일 때)
        if (num === 3) {
            const isChecked = $('input[name="tadd1"]:checked').length > 0;

            if (!isChecked) {
                alert("설문을 선택해주세요");
                return; // 선택되지 않았으면 페이지 이동 안함
            }
        }

        // 페이지 이동 처리
        $('.section0' + num).fadeOut(function() {
            $('.section0' + (num + 1)).fadeIn();
            $(document).scrollTop(0);
            if(num == 3 ){
                $('.formContents ').css({maxHeight: '100%', overflowY: 'auto'});
                // $('#wrap .formContents').css({position: 'relative'});
            }
        });
    }

    function agreementContent7(){
        var agent 		= document.getElementById("agent").value;
        var objectItems = document.getElementById("objectItems").value;
        
        var html  = "";
            html += "<div class='agBox' text-align: left;'>";
            html += "<label class='agree_all_wrapper'><input id='agree_all' name='' type='checkbox' value=''><span>전체 동의</span></label><br>";
            html += "<label style='margin-bottom: 7px;'><input class='agree-item' name='agBox' type='checkbox' value='Y'><span>개인정보수집이용동의 (필수)</span></label> <a href='#' class='btn-agreement-01'>[자세히 보기]</a><br>";
            html += "<label style='margin-bottom: 7px;'><input class='agree-item' name='mktchk2_val' id='mktchk2_val' type='checkbox' value=''><span>개인정보 제 3자 제공동의 (선택)</span></label> <a href='#' class='btn-agreement-02'>[자세히 보기]</a><br>";
            html += "</div>";
            
            html += "<div class='agreement good_01'>";
            html += "<div class="button"><a href="${resVo.agreementUrl}" target="_agreement" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;"  target="_blank">개인정보 처리방침</a></div>";
            html += "<h3>개인정보처리방침</h3>";
            html += "<ol>";
            html += "	<li>개인정보 수집주체 : ${resVo.agent}</li>   ";
            html += "	<li>개인정보 수집항목 : ${resVo.objectItems}</li>   ";
            html += "	<li>개인정보 수집 및 이용목적 : ${resVo.agent}에서 ${resVo.objectName} 상담활용(전화,문자)</li>   ";
            html += "	<li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>   ";
            html += "</ol>";
            html += "<br>";
            html += "<h3>개인정보 취급 위탁</h3>";
            html += "<ol>";
            html += "	<li>개인정보 취급 위탁을 받는자 : (주)리스타</li>";
            html += "	<li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>";
            html += "	<li class='desc'>*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>";
            html += "</ol>";
            html += "<br>";
            html += "</div>";
            
            html += "<div class='agreement mkt_agreement good_02'>"; 
            html += "<ol>";
            html += "<li>굿닥의 이벤트 소식 수신에 동의하시면</li>";
            html += "<li>굿닥에서 제공하는 이벤트와 관련된 소식정보를 문자메시지로 받아보실 수 있으며,</li>";
            html += "<li>미 동의 시에도 이벤트 참여 및 굿닥 서비스이 이용에 관한 불이익은 없습니다.</li>";
            html += "</ol><br>";
            html += "</div>";
            
            document.getElementById("agreementContent7").innerHTML = html;
            
            $('#agree_all').on('click', function() {var isChecked = $(this).prop('checked');$('.agree-item').prop('checked', isChecked).trigger('change'); }); // 전체
            $('[class^="btn-agreement"]').bind('click', function(e) {e.preventDefault();e.stopPropagation();var classNumber = $(this).attr('class').match(/btn-agreement-(\d+)/)[1];$('.good_' + classNumber).slideToggle();}); // 토글
    }

    //submit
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
		
		// let tage = procForm.querySelector('input[name="tage"]:checked');
		// if (!tage) {
		// 	alert("연령 항목을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='age']").value = tage.value;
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