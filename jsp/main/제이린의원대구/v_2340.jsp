<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard';
    font-weight: 400;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 500;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Medium.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Medium.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Medium.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 600;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 700;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.otf') format('opentype');
}
#wrap {font-family: 'Pretendard';}

/* 설문영역 */
.question_box {padding-top: 8.55%;}
.question_box .question {font-size: 3.125rem; font-weight: bold;   letter-spacing: -0.2344rem; text-align: center; padding: 1.9375rem 0;}
.question_box .q_select {display: flex; justify-content: center; flex-wrap: wrap; gap: 12px; margin: 0 2.3125rem 2.5rem; padding: 0 0 2.5rem; border-bottom: 2px dashed #000;}
.question_box .q_select label {width: calc((100% - 12px) / 2);}
.question_box .q_select label img {width: 100%;}
.form input[type="radio"] + span:before {border-radius: 0; border-color: #000;}

/* db영역 */
.user_box {margin: 0 2.3125rem 2.25rem; display: flex; align-items: center; justify-content: center; flex-wrap: wrap; column-gap: 12px;}
.user_box .user_input:last-child {width: 100%;}
.user_box .user_input {width: calc((100% - 12px) / 2);}
.user_box .user_input:not(:last-child){margin-bottom: 12px;}
.user_box .user_input .title {font-size: 1.875rem; font-weight: 500; letter-spacing: -0.1713rem; text-align: center; color: #000; width: 9.625rem; padding: 1rem 0;}
.user_box .user_input input {text-align: center; font-size: 1.5625rem; font-weight: 300; letter-spacing: -0.1175rem; padding: 1.1875rem 1.875rem; border: 1px solid #000; border-radius: 10px; box-sizing: border-box; background-color: #ffff;}
.user_box .user_input input::placeholder{color: #ccc; font-weight: 500;}

/* submit */
.submit_box {display: flex; justify-content: center; margin-bottom: 3%; column-gap: 12px; padding: 0 2.3125rem;}
.form .submit {height: 100px;}
.form .submit input[type="image"] {width: auto; height: 100%; object-fit: contain;}

.form .agBox {margin: 0 auto; margin-bottom: 1.5625rem;}

/* 대상, 이벤트기간, 안심문구 */
.form .description {padding-bottom: 2.3125rem;}
.form .description p {font-size: 0.9375rem; letter-spacing: -0.0706rem; font-weight: normal; padding: 0; margin-bottom: 0.75rem;}
.form .description span,
.form .description .ad_txt {font-size: 0.75rem; letter-spacing: -0.0563rem;}

/* 신청자현황 영역 */
.sign_wrap { overflow: hidden; background-color: #56364e; padding-bottom: 5%;}
.subscribe_title {font-size: 250%; font-weight: 700; letter-spacing: -1px; text-align: center; width: 100%; margin: 0 auto; padding: 3% 0;}
.sign {padding-bottom: 5%; display: flex; gap: 6%;width: max-content;}
.subscribe {background: none; display: flex; gap: 2%; padding: 0; animation: slide 30s linear infinite; flex-shrink: 0; width: max-content;}
.subscribe .content {border-radius: 0.8em; background-color: #603e58; flex-shrink: 0; border-bottom: none; padding: 1.5em; color: #fff;}
.subscribe .content div.msg {font-size: 120%; margin-bottom: 3%;}

.icon-area {width: 48px; height: 48px; margin: 0 auto;}
.font-pink {color: #ff10c6;}

/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}

@media screen and (min-width: 641px) {
	.form .question_box input[type="checkbox"] + span, .form .question_box input[type="radio"] + span {font-size: 1.9688rem; padding-left: 27px;}
    
}
@media screen and (max-width: 640px){
    .form .submit {height: 50px;}
    .icon-area {width: 38px; height: 38px;}
}
@media screen and (max-width: 430px){
	.form .description p {margin-bottom: 0; font-size: 1.6rem;}
	.form .description span,
	.form .description .ad_txt {font-size: 1.4rem;}

	.sign_wrap .container.sign .subscribe .content .msg {font-size: 1.95rem;}

}
</style>
<div id="wrap"> 
    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
	</div>
	
    <div class="form">
		<form id="form-1" method="POST" action="" accept-charset="utf-8"> 

		<div class="question_box">
            <div class="img-area icon-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon_01.png"></div>
			<div class="question">당신의 <span class="font-pink">고민 부위</span>를 <br /> 선택해주세요.</div>
            <div class="q_select">
                <label><input type="radio" name="tadd1" value="팔자주름"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                <label><input type="radio" name="tadd1" value="처진피부"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                <label><input type="radio" name="tadd1" value="피부탄력"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                <label><input type="radio" name="tadd1" value="여러부위"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
            </div>
		</div>

		<div class="user_box">
			<div class="user_input row">
				<input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름">
			</div>
			<div class="user_input row">
				<input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
			</div>
			<div class="user_input row">
				<input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호('-'없이 입력)">
			</div>
		</div>

        <div class="formContents">
            <div class="agBox">
                <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
            </div>
            <div class="agreement">
				<div class="button"><a href="${resVo.agreementUrl}" target="_agreement" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;"  target="_blank">개인정보 처리방침</a></div>
				<h3>개인정보처리방침</h3>
                <ol>
                    <li>개인정보 수집주체 : 제이린의원</li>
                    <li>개인정보 수집항목 : ${resVo.objectItems}</li>
                    <li>개인정보 수집 및 이용목적 : 제이린의원에서 ${resVo.objectName} 상담활용(전화,문자)</li>
                    <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>
                </ol><br/>
                <h3>개인정보 취급 위탁</h3>
                <ol>
                    <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                    <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                    <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                </ol>
			</div>
			<div class="submit_box">
				<div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
				<div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
			</div>

            <div class="description">
				<p id="event-period">이벤트 기간 :</p>
                <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를<br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span id="target">대상 : ${resVo.target}</span>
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
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
		<div class="subscribe_group marquee__group subscribe"></div>
	</div>

    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>

</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->

<script>
    $(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
		getComment(`${eventSeq}`); // 댓글 관련 함수
	});

	//폰트 사이즈
	function setFontSize(){
		const wrap = document.getElementById('wrap');
		const wrapWidth = wrap.offsetWidth;
	
		// #wrap의 width를 기준으로 font-size 설정
		document.documentElement.style.fontSize = (wrapWidth / 818) * 16 + 'px';
	}
	window.addEventListener('resize', setFontSize);
	setFontSize();


    //설문 클릭시 이미지 on/off
    $('input[name*="add"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    //댓글 마퀴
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


	function fnForm(formId){
	/* form 자동 처리 방지 */
	event.preventDefault();
	/* form id로 proc */
	let procForm = document.getElementById(formId);
	
	let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
	if (!selectedRadio1) {
		alert("고민 부위를 선택해주세요.");
		return;
	} else {
		procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
	}
	
    /*
	let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
	if (!selectedRadio2) {
		alert("설문2 항목을 선택해주세요.");
		return;
	} else {
		procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
	}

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