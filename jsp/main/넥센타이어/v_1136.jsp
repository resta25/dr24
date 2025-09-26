<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
* {letter-spacing: -0.04em; box-sizing: border-box; font-family: 'Noto Sans KR', sans-serif;}

/* 하단 form-inner */
.form_inner {background: #000; padding: 9.5% 7.5% 4%;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {}
.formGroup .user_info {display: flex; flex-flow: column; row-gap: 5%; margin-bottom: 3%; background-color: #fff; padding: 3.057% 4.75%; border-radius: 15px;}
.legend {margin-bottom: 1%; font-weight: 700; color: #000; font-size: 150%;}

.question_box {display: flex; flex-flow: column; }
.question_box .q_select {background: #353535; color: #fff; font-size: 150%; padding: 2%; padding-right: 0; border-radius: 0.5rem;}
/* 개인정보처리방침 영역 */
.form .agBox {margin: 3.5% auto 3%; color: #fff;}

/* 개인정보 처리방침 */
.form input[type="checkbox"] + span:after {border-color: #fff;}

.form .inp {
    color: #000;
    font-size: 150%;
}

label {font-size: 215%;}
.btn-agreement {font-size: 215%; color: #ffe300;}
.form .submit {padding: 0;}
.form .submit input{width: 100%;}

.form .description {margin: 3% 0; color: #fff;}
.form .description span {color: #ffe300; padding: 0; font-size: 125%;}
.form .description .ad_txt, .form .description div.ad_txt + span {font-size: 100%; color: #fff;}

.color-bg {
        background-color: #ffee82;
        font-weight: 700;
        border-radius: 1em;
    }

@media screen and (max-width: 500px){
    .form_inner {padding: 5%;}
    .legend, .form .inp{font-size: 135%;}
    label, .btn-agreement {font-size: 135%;}
    .form .description span {font-size: 100%;}
}
</style>

<div id="wrap"> 
    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div> -->
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
			<div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required value="" autocomplete="off" >
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" value="" required="" autocomplete="off" maxlength="11">
                </div>
                <div class="user_info">
                    <span class="legend">차종</span>
                    <input type="text" name="tadd1" class="inp" required autocomplete="off" value="">
                </div>
			</div>

            <div class="agBox">
                <label><input name="agBox" type="checkbox"><span>개인정보 처리방침</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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


            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.jpg"></div>
        
            <div class="description">
                <span>렌탈 불가 차종 : 포터, 봉고, 트럭, 21인치 이상 타이어</span>
            </div>

            <div class="description">
                <p>이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span>대상 :  <?=$this->landing['target']?> </span>
            </div>
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
        </div>
		<input type="hidden" id="branch" 		name="branch" value="${resVo.branch}"/>
		<input type="hidden" id="eventSeq" 		name="eventSeq" value="${resVo.eventSeq}"/>
		<input type="hidden" id="site" 			name="site" value="${site}"/>
		<input type="hidden" id="media" 		name="site" value="${media}"/>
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
    </form>
	</div>

    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.gif"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.png"></div>
    </div>

    <!-- <div class="img-area fixed db_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.jpg"></div> -->
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function(){
	    initDate();/* 기간항목 start */

	    blockSourceView();//드래그, 우클릭 방지
	});


	setInterval(function(){
        $('.subscribe .content:first').slideUp(function(){
            $(this).show().parent().append(this)
        })
    },2000);


    // db-btn 클릭시 db단 이동
    $('.db_btn').on('click',function(){
        const formOffset = $('.form_inner').offset().top;

        $('html, body').animate({
            scrollTop: formOffset
        }, 500); // 500ms 동안 스크롤 이동
    })

	//새로운 submit
	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		let selectedRadio1 = procForm.querySelector('input[name="tadd1"]');
			if (!selectedRadio1.value === "") {
				alert("설문1 항목을 선택해주세요.");
				return;
			} else {
				procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
			}

		// 필수값 체크 항목
		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			// ,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}

</script>