<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

#wrap {font-family: 'Pretendard';}

/* 상단 영역 */
.video-container  {position: relative;}
#location { position: absolute; bottom: 12%; left: 4%; width: 50%; border-radius: 0.7rem;}
.text-img {position: absolute; bottom: 16%; right: 3%; width: 40%;}
.text-img img {width: 100%;}
.count-box {position: absolute; bottom: 11%; right: 4%; font-size: 1.8rem; color: #fff; background: #300768;}
.pointColor {color: #ff7e30; font-weight: 700;}
.pointColor.blink { animation: blink 1s step-end infinite; }

.form {background: #fff; border-radius: 2rem 2rem 0 0; text-align: center; padding: 1.5rem 2rem;}
.text-area {font-size: 1.7rem; letter-spacing: -1px; font-weight: 500; padding-bottom: 3rem;}
.text-area p {margin: 0; padding: 0;}
.text-area p:nth-of-type(2) {color: #ec4214; font-weight: 600; text-decoration: underline;}

.question_box {padding-bottom: 2rem;}
.question {width: 60%; margin: 0 auto 2rem;}
.question img {width: 100%;}
.q_select {display: flex; gap: 1rem; justify-content: center;}
.q_select label {width: calc(100% / 4 - 1rem);}
.q_select label img {width: 100%;}

.form .db-box {padding: 2rem 0 0; border-top: 2px dashed #d4d5db;}
.form .db-box input {background: #fff; border: 2px solid #abacba; border-radius: 0.4rem; font-size: 1.5rem; text-align: center; padding: 1.5rem 0; width: 49.5%;}
.form .db-box input:nth-of-type(3) {width: 100%; margin-top: 0.5rem;}


.form .agBox {width: 100%; margin: 1rem auto; font-size: 1rem;}
.form .table_box.rowBorder input[type="radio"] + span {padding: 0 14px 0 22px;}

.form .submit {display: flex; align-items: center; justify-content: space-between;}
.form .submit input[type="image"] {width: 49%;}

@keyframes blink {
  50% { opacity: 0; }
}

@media screen and (max-width: 768px){
}
@media screen and (max-width: 430px){
    .count-box {font-size: 0.9rem;}
    .text-area {font-size: 1.2rem; padding-bottom: 2rem;}
    .q_select {gap: 0.5rem;}
    .q_select label {width: calc(100% / 4 - 0.5rem);}
    .form .db-box input {width: 49%; font-size: 1.2rem; padding: 1.2rem 0;}
    .form .agBox {font-size: 0.7rem;}
}
@media screen and (max-width: 768px){
}

</style>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard.css" type="text/css"/>
<div id="wrap"> 
    <div class="img-area video-container">
        <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg">
        <video id="location" playsinline="" muted="" loop="" src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
        <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
        <div class="img-area text-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
        <div class="count-box">
            <span class="count-txt">금일 체험단 <span class="pointColor"></span> 남았습니다</span>
        </div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

            <div class="text-area">
                <p>보기 드문 인모드 9,900원 혜택!</p>
                <p>아래 설문 참여시 바로 받으실 수 있어요</p>
            </div>
            <div class="question_box">
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="이중턱"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                    <label><input type="radio" name="tadd1" value="볼살"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                    <label><input type="radio" name="tadd1" value="잔주름"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                    <label><input type="radio" name="tadd1" value="복합&기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
                </div>
            </div>

            <div class="formContents">
                <div class="db-box">
                    <input type="text" id="name" name="name" class="inp" required="" autocomplete="off" placeholder="이름"/>
                    <input type="tel" id="age" name="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이"/>
                    <input type="tel" id="phone" name="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호('-'없이)">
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
                        <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                        <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                        <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                    </ol>
                </div>
                <div class="submit">
                    <input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png">
                    <input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                </div>
                <div class="description bottom">
                    <span>대상 : ${resVo.target}</span>
                    <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를<br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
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
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.png"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    // 설문 on/off
    $('input[name*=tadd]').bind('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // 상단 카운트
    $(function () {
        const $el = $('.pointColor');
        let n = 8;
        const min = 3;

        // 초기 표시 + 깜빡임 시작
        $el.text(n + '명').addClass('blink');

        const timer = setInterval(function () {
            if (n > min) {
            n -= 1;
            $el.text(n + '명');
            }
            if (n === min) {
            clearInterval(timer);
            // 깜빡임을 멈추고 싶다면 아래 주석 해제
            // $el.removeClass('blink');
            }
        }, 5000); // 5초 간격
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
        //     alert("설문2 항목을 선택해주세요.");
        //     return;
        // } else {
        //     procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
        // }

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
        
        validateForm(procForm, required);
    }
</script>