<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {font-family: 'GmarketSansMedium'; src: url('https://cdn.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff'); font-weight: normal; font-style: normal;}
#wrap {font-family: 'noto sans kr'; background: #fff;}
.formContents {padding-bottom: 1rem;}
.formContents > .img-area {margin-bottom: 5%;}

/* 설문영역 */
.question  {width: 60%; margin: 0 auto 2rem;}
.q_select {display: flex; align-items: center; justify-content: center; gap: 1rem; padding-bottom: 2rem; width: 90%; margin: 0 auto; border-bottom: 1px dashed #000;}
.q_select label {width: calc(100% / 3);}
.q_select label img {width: 100%;}

.formContents .user_box {display: flex; flex-flow: row wrap; justify-content: space-between; width: 90%; margin: 2rem auto 0;}
.formContents .user_box input { background: #fff; border: 2px solid #000; width: 49%; font-size: 2rem; padding: 1.5rem 0; text-align: center; border-radius: 0.4em;}
.formContents .user_box input:nth-of-type(3) {width: 100%; margin-top: 1rem;}
.formContents .user_box input::placeholder {color: #9d9d9d; font-size: 80%;}

.form .agBox {margin: 3% auto;}
.form .description {margin: 5% 0;}

.form .submit {display: flex; gap: 2%; width: 90%; margin: 0 auto;}
.form .submit input[type="image"] {width: 49%;}

/* 실시간 신청 현황 */
.sign_wrap { overflow: hidden; background: #3c1231;}
.subscribe_title {width: 100%; margin: 0 auto;}
.sign {padding-bottom: 5%; display: flex; gap: 6%;width: max-content;}
.subscribe {background: none; display: flex; gap: 2%; padding: 0; animation: slide 30s linear infinite; flex-shrink: 0; width: max-content;}
.subscribe .content {border-radius: 0.8em; background-color: #4a1e3f; color: #fff; flex-shrink: 0; border-bottom: none; padding: 1.5em;}
.subscribe .content .msg {padding-bottom: 1.5rem;}

.description {display: flex; align-items: center; justify-content: center; gap: 2rem; background: #f1f1f1; color: #999; padding: 1rem; border-bottom: 1px solid #ddd;}
.description p,
.description span {font-size: 0.9rem; padding: 0; margin: 0; font-size: 0.7rem;}

/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}

@media screen and (max-width: 430px){
    .formContents .user_box input {padding: 0.9rem 0; font-size: 1.2rem;}
    .description {flex-direction: column; gap: 0;}
}

@media screen and (max-width: 395px){
}

@media screen and (max-width: 375px){
}


</style>
<div id="wrap"> 
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

		<div class="formContents">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
            <div class="question-box">
                <div class="question img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="1~5개"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                    <label><input type="radio" name="tadd1" value="5~10개"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                    <label><input type="radio" name="tadd1" value="10개 이상"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                </div>
            </div>
            <div class="user_box">    
                <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름">
                <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호('-'없이 입력)">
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
                <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.jpg">
                <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.jpg">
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

    <!-- 신청자 현황 -->
    <div class="sign_wrap">
        <div class="subscribe_title img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
        <div class="container sign">
			<div class="subscribe_group marquee__group subscribe"></div>
        </div>
    </div>

    <div class="description">
        <p id="event-period">이벤트 기간 :<?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
        <span id="target">대상 : ${resVo.target}</span>
    </div>

	<div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>

<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function(){
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
		getComment(`${eventSeq}`);
    });
	
	function returnComment(resultData, meoreData){
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in resultData) {
				var html  = '<div class="content" data-id="'+ data[v].seq +'">';
					html += '	<div class="msg">'+ data[v].memo +'</div>';
					html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
					html += '	<div class="date">'+ data[v].regDate +'</div>';
					html += '</div>';
				
				$(obj).append(html);
			}
		});
	}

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
		
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}
		
		// let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`).value;
		// procForm.querySelector("input[name='add2']").value = selectedRadio2;
		
		// let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
		// procForm.querySelector("input[name='add3']").value = selectedRadio3;
		
		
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
		
		validateForm(procForm, required);
	}
</script>