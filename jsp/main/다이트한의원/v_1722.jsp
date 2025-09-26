<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
.hide{display:none;}
#wrap {background: #f0f0f0; font-family: 'Pretendard-Regular'; max-width: 600px; height: 100vh; overflow: hidden;}
#wrap .formContents {position: static;}
.form {background: transparent; position: static;}
.point {font-weight: 700; font-style: normal; color: #a1294d; padding-right: 1%;}
.q_point {font-weight: 700; font-size: 130%; color: #5a16b9;}
.q-num {color: #a1294d;}
.page_inner .text_box .question {font-size: 193%; text-align: center; padding-bottom: 5%;}
.container {position: absolute; bottom: 0;}

.formGroup {padding: 8% 5% 5%;}
/* page-1 */
.page_inner {padding: 8% 5% 5%;}
.page_inner .text_box {text-align: center;  letter-spacing: -1px;}
.page_inner .text_box p {padding: 0; margin: 0;}
.page_inner .text_box .benefit {font-weight: 700; font-size: 195%; padding-bottom: 5%;}
.page_inner .text_box .desc {display: flex; align-items: center; justify-content: center; font-size: 160%;}
.page_inner .text_box .desc:not(:last-child) {padding-bottom: 2%;}
.page_inner .text_box .desc img {width: 4.5%; margin-right: 1%;}
.page_inner .next {margin: 10% auto 0; width: 100%; cursor: pointer;}

/* page-2  */
/* #page-2 .page_inner .text_box .desc {font-weight: 700; } */
.page_inner .text_box .text {width: 40%; margin: 3% auto;}
.page_inner .text_box .text img {width: 100%;}

/* page-3 */
.question_box .question {font-size: 270%; font-weight: 700; text-align: center; padding-bottom: 5%;}
.question_box .q_select {display: flex; flex-flow: row wrap; justify-content: space-between; padding-bottom: 30%;}
.question_box .q_select label {font-size: 150%;}


/* page-4 */
#page-4 .text {font-size: 270%; text-align: center; padding-bottom: 5%;}
.form .table_box {width: 92%; padding: 0; border-radius: 0.5rem;}
.table_box .user_row {display: flex;}
.table_box .user_info {display: flex; flex-flow: column; background: #f7f7f7; width: 100%; border: 1px solid #c5c5c5; }
.table_box .user_info .title {font-size: 100%; font-weight: 700; padding: 5% 0 0 5%;}
.table_box .user_info input{padding: 6% 5%; font-size: 150%; text-align: center;}
.table_box .user_info.phone .title {padding: 2% 0 0 2%;}
.table_box .user_info.phone input {padding: 2.8% 0%; font-size: 150%; text-align: center;}

.table_box .user_info.phone {border-bottom-left-radius: 0.8rem; border-bottom-right-radius: 0.8rem; border-top: 0;}
.table_box .user_row .user_info:nth-child(1) {border-top-left-radius: 0.8rem; border-right: 0;}
.table_box .user_row .user_info:nth-child(2) {border-top-right-radius: 0.8rem;}

.form .submit {margin: 2% auto; width: 100%; padding: 0;}
.form .submit input[type="image"] {width: 100%;}


/* 안심문구, 대상, 이벤트기간 */
.form .description {padding: 2% 0;}
.form .description p,
.form .description .ad_txt,
.form .description span {font-size: 70%; font-weight: normal; padding: 0;}

.form .agBox {margin: 3% auto;}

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



@media screen and (max-width: 430px) {
    .page_inner .text_box {font-size: 120%;}
    .question_box .q_select label {font-size: 105%;}
    .table_box .user_info.phone .title {padding: 2% 0 0 2%;}
    .table_box .user_info input {padding: 5% 0;}
    .form .submit {padding: 0;}

    .page_inner .text_box .benefit {font-size: 150%;}
    .page_inner .text_box .desc {font-size: 130%;}
    .page_inner .text_box .question {font-size: 130%;}
    .page_inner .text_box .desc {font-size: 120%;}

    .question_box .question {font-size: 220%;}
    #page-4 .text {font-size: 200%;}

}

@media screen and (max-width: 395px) {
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
            <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
            <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
        </ol>
	</div>	
</div>
<div id="wrap">
	<div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">
        
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="formContents">
            <section class="page section01" id="page-1">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
                <div class="page_inner">
                    <div class="text_box">
                        <p class="benefit">[혜택 사항 안내]</p>
                        <p class="desc"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_01.png"><em class="point">부위 상관없이</em> 다이어트</p>
                        <p class="desc"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_02.png"><em class="point"> 체험가</em> 적용</p>
                        <p class="desc"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_03.png"><em class="point"> 쉽게 살 뺄 수 있는</em>절호의 기회</p>
                    </div>
                    <div class="next img-area"  onclick="pageFuc(1,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
                </div>
            </section>

            <section class="page hide section02" id="page-2">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
                <div class="page_inner">
                    <div class="text_box">
                        <p class="question">이런 분들이라면 <span class="q_point">만족도 100%</span> 입니다</p>
                        <p class="desc"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_01.png"><em class="point">운동으로</em> 살 빼기 싫으신 분</p>
                        <p class="desc"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_01.png"><em class="point">단식으로</em> 살 못 빼시는 분</p>
                        <p class="desc"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_01.png"><em class="point">목표 체중까지</em> 도달하기 힘드신 분</p>
                        <p class="desc"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_01.png"><em class="point">살 빼면서 건강까지</em> 챙기고 싶으신 분</p>
                    </div>
                    <div class="next img-area"  onclick="pageFuc(2,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
                </div>
            </section>

            <section class="page hide section03" id="page-3">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                <div class="page_inner">
                    <div class="question_box">
                        <div class="question"><span class="q-num">Q</span> 감량 목표 체중은?</div>
                        <div class="q_select">
                            <label><input type="radio" name="tadd1" value="5kg 이하"><span>5kg 이하</span></label>
                            <label><input type="radio" name="tadd1" value="5~10kg"><span>5~10kg</span></label>
                            <label><input type="radio" name="tadd1" value="10~20kg"><span>10~20kg</span></label>
                            <label><input type="radio" name="tadd1" value="20kg 이상"><span>20kg 이상</span></label>
                        </div>
                    </div>
                    <div class="next img-area"  onclick="pageFuc(3,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
                </div>
            </section>

            <section class="page hide section04" id="page-4">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>
                <div class="formGroup">
                    <div class="img-area text"><span class="point">확실하게</span> 살 빼드려요!</div>
                    <div class="table_box">
                        <div class="user_row">
                            <div class="user_info">
                                <input type="text" id="name" name="name" class="inp" required="" autocomplete="off" placeholder="이름">
                            </div>
                            <div class="user_info">
                                <input type="tel" id="age" name="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                            </div>
                        </div>
                        <div class="user_info phone">
                            <input type="tel" id="phone" name="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호">
                        </div>
                    </div>

                    <div class="agBox">
                        <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                    </div>

                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>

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
	})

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
		
		// let selectedRadio2 = procForm.querySelector('input[name="tadd2"]:checked');
		// if (!selectedRadio2) {
		// 	alert("연령 항목을 선택해주세요.");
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