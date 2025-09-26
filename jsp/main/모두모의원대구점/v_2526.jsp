<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {background: #fff;}
/* 비디오 영역 */
.video_01 {width: 100%;}

/* 슬라이드 영역 */
.slide_container {position: relative;}
.mySwiper {width: 95%; position: absolute !important; top: 20%; left: 50%; transform: translateX(-50%);}
.swiper-slide {text-align: center;}
.swiper-slide img {width: 80%;}
.swiper-button-next:after,
.swiper-button-prev:after {color: #644b2b;}

/* form inner 영역 */
.form {position: relative;}
.form_inner {background: #fff; padding: 5% 10%;}

/* 설문영역 */
.form .question_box {position: relative;}
.form .question_box .question {}
.form .question_box .question img {width: 100%;}
.form .question_box .q_select {position: absolute; top: 60%; left: 50%; transform: translateX(-50%); width: 100%; display: flex; justify-content: center;}
.form .question_box .q_select label:not(:last-child) {margin-right: 5%;}
.form .question_box .q_select label span {font-size: 1.6em;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {}
.formGroup .user_info {}
.formGroup .user_info:not(:last-child) {margin-bottom: 1.5%;}
.formGroup .user_info .legend {padding: 2%; font-weight: 700; font-size: 110%;}
.formGroup .user_info input {padding: 2%; padding-top: 0; font-size: 110%; background: #f0f0f0; border-radius: 0.2rem; border: solid 0.5px #000;
padding: 3% 0; text-align: center;  font-size: 150%;}
.formGroup .user_info input::placeholder {color: #666;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}

/* 비용 결과 영역 */
.result_box {position: relative; margin: 3% 0;}
#result {font-size: 2.5em; position: absolute; bottom: 18%; left: 5%;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {margin: 5% 0;}
.form .description p {}
.form .description .ad_txt {}
.form .description span {}


.form .submit {width: 80%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

@keyframes pulsating {
	0% {transform: scale(1);}
	50% {transform: scale(0.95);}
	100% {transform: scale(1);}
}

@media screen and (max-width: 430px){
    .form_inner {padding: 5%;}
    .form .question_box .q_select label span {font-size: 1.2em;}
    #result {font-size: 1.4em;}
}

@media screen and (max-width: 395px){

}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>

<div id="wrap">
    
    <div class="video_container">
        <video class="video_01" playsinline="" muted="" loop="" src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
        <script>setTimeout(function(){ $('.video_01').trigger('play') }, 500);</script>
    </div>

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="form_inner">
            <div class="question_box">
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="이마"><span>이마</span></label>
                    <label><input type="radio" name="tadd1" value="정수리"><span>정수리</span></label>
                    <label><input type="radio" name="tadd1" value="여러부위"><span>여러부위</span></label>
                    <label><input type="radio" name="tadd1" value="기타"><span>기타</span></label>
                </div>
            </div>
			<div class="formGroup">
                <div class="description">
                    <p id="event-period"></p>
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span class="target">대상 : ${resVo.target}</span>
                </div>

                <div class="user_info user_name">
                    <input type="text" name="name" id="name" class="inp" required  autocomplete="off" placeholder="이름" >
                </div>
                <div class="user_info user_age">
                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                </div>
                <div class="user_info user_phone">
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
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
            <div class="img-area result_box">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png">
                <span id="result"></span>
                <script>$('input[name="name"]').keyup(function(){$("#result").text($('input[name="name"]').val());});</script>
            </div>
            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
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

    <div class="subscribe" data-limit="10"></div>
    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.png"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function(){
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지

        getComment(`${eventSeq}`);
        $('.subscribe').on("click", ".btn_moreSubscribe", function(e) {
            $('.btn_moreSubscribe').prop('disabled', true);
            e.preventDefault();
            getComment(`${eventSeq}`);
        });
    });

    // 댓글 더보기
    function returnComment(resultData, meoreData){
        var today = new Date();   
            var month = today.getMonth() + 1;
            var dateNum;
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '</div>';
                
                $(obj).append(html);
            }
            if(meoreData > 10) {
                $(obj).append('<button type="button" class="btn_moreSubscribe">댓글 더보기 &raquo;</button>');	
            }
        });
    }

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		// let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		// if (!selectedRadio2) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		// }
	
		/*
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`).value;
		procForm.querySelector("input[name='add2']").value = selectedRadio2;
		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
		procForm.querySelector("input[name='add3']").value = selectedRadio3;
		*/
		
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			, 'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForms(procForm, required);
	}

</script>