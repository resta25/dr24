<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {font-family: 'noto serif'; background: #fff;} 

/* 하단 form-inner */
.form_inner {background: #efefef; padding: 0 4rem 3.9375rem;}
.formGroup-bg {padding: 0 4rem 3.9375rem;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {padding-top: 5%;}
.formGroup .user_info {display: flex; align-items: center; margin-bottom: 1.2rem; background: #fff; border: 2px solid #000; padding: 1.5rem 2rem; border-radius: 0.5rem;}
.legend {font-weight: 700; font-size: 1.5rem; width: 20%; box-sizing:border-box;}
.formGroup .user_info input {font-size: 1.5rem; box-sizing:border-box; font-family: 'noto sans kr';}

.question_box {}
.question_box .question {width: 100%; margin: 0 auto 1.5rem;}
.question_box .question img {width: 100%;}
.question_box .q_select {display: flex; flex-direction: column;}
.question_box .q_select label {margin-bottom: 1rem;}
.question_box .q_select label img {width: 100%;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {}

/* 질문 박스 영역 */
.qna_box {padding: 1.8125rem 1.9375rem; background: #f1f1f1;}
.qna_box .qna_inner {background: #fff; padding: 1.375rem; border-radius: 1rem; border: solid 1px #e5e5e5;}
.qna_box .qna_content {}
.qna_box .qna_content .question {}
.qna_box .qna_content .question img {width: 100%;}
.qna_box .qna_content .answer {display: none;}
.qna_box .qna_content .answer img {width: 100%;}

/* submit */
.form .submit {width: 95%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

@media screen and (max-width: 780px){
}

@media screen and (max-width: 680px){
}

@media screen and (max-width: 480px){
}

@media screen and (max-width: 430px){
    .legend,
    .formGroup .user_info input {font-size: 2rem;}
}
</style>
<div id="wrap"> 
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
    
    <div class="form">
        <form id="form-1" method="POST" action="" accept-charset="utf-8"> 

        <div class="form_inner">
            <div class="question_box">
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="인터넷"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                    <label><input type="radio" name="tadd1" value="인터넷 + TV"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                    <label><input type="radio" name="tadd1" value="인터넷 + TV + 유심"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                </div>
            </div>
        </div>
        <div class="formGroup-bg">
            <div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required value="" autocomplete="off" placeholder="이름을 입력해주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" value="" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
                </div>
            </div>
    
            <div class="agBox">
                <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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
    
            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
        
            <div class="description">
                <p id="event-period">이벤트 기간</p>
                <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target" id="target">대상 : ${resVo.target}</span>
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
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div> -->
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    //rem단위 퍼센트 변환
    function setFontSize(){
		const wrap = document.getElementById('wrap');
		const wrapWidth = wrap.offsetWidth;
	
		// #wrap의 width를 기준으로 font-size 설정
		document.documentElement.style.fontSize = (wrapWidth / 818) * 16 + 'px';
	}
	window.addEventListener('resize', setFontSize);
	setFontSize();

    //설문 클릭시 이미지 on/off
    $('input[name*="tadd"]').on('click', function(){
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
            // ,'age': '나이'
            ,'phone': '전화번호'
            ,'add1': '설문1'
            // ,'add2': '설문2'
            // ,'add3': '설문3'
            ,'agBox': '개인정보'
        };
        
        validateForm(procForm, required);
    }
</script>