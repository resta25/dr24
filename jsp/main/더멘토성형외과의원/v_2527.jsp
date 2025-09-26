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
@font-face {
    font-family: 'Pretendard';
    font-weight: 800;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraBold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraBold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-ExtraBold.otf') format('opentype');
}
input{letter-spacing: -1px; font-family: 'Pretendard', sans-serif;}
button{margin: 0; padding: 0; background-color: transparent; border: none; cursor: pointer;}

#wrap{max-width: 600px; letter-spacing: -1px; font-family: 'Pretendard', sans-serif;overflow: hidden; display: flex; flex-direction: column;}
.form{flex-grow: 1; background: #f1f1f1;}
.page:not(#page-1){display:none;}
.pointColor{color: #fdff3e;}

.icon_box {padding:5% 10% 0;}
.icon_box .icon{width:18%;margin:0 auto;transform: translateY(0%); animation: animate__floundering 1.5s cubic-bezier(.49,.16,.32,.86) infinite;}
.icon_box .shadow{width:20%;margin:2% auto 0;}
@keyframes animate__floundering { 50% {transform: translateY(-15%);} }

.page-1 {position:relative;}
#page-1 .btn_agree {width: 80%; margin: 0 auto;}

/* popup */
.popup_box .popup-overlay {display: none; position: fixed; top: 50%; left: 50%; width: 100%; height: 100%; transform: translate(-50%, -50%); max-width: 600px; z-index: 888; opacity: 0.5; background-color: #000;}
.popup_box .img-area {display: none; z-index: 999; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); width: 80%; max-width: 540px; margin: 0 auto;}

/* paging */
.page .paging{display: flex; justify-content: space-between; padding: 3% 7% 5%;}
.page .paging button{width: 48%; box-sizing: border-box;}
.page .paging button img{width:100%;}
.page .paging button a{display:block;}

/* add 설문 */
#page-1 .question_box .question {width:88%; max-width: 528px; margin: 0 auto; padding: 3% 0 0;}
.question_box .question img{width: 100%;}
.question_box .q_select{display: flex; flex-direction: column; align-items: center; gap:3%; padding: 5% 5% 10%;}
/* .question_box .q_select label{width: 85%; max-width: 657px; box-shadow:
    5px 10px 15px 10px rgba(0, 0, 0, 0.05);
margin-bottom: 0.8125rem;} */
.question_box .q_select label {margin-bottom: 3.7%;}
.question_box .q_select label img{width: 100%;}

/* db단 */
/* #page-3 .question_box .question{padding: 7% 0 0;} */
.form-group {display: grid; gap: 19px; width: 80%; margin: 0 auto; padding: 3% 0 0%;}
.form-group > .item .inp {padding: 2.3% 4%; text-align: center; font-size: clamp(14px, 5vmin, 3rem); border-radius: 16px; border: solid 2px #8996fa; background-color: #fff;}
.form-group > .item .label{padding: 5% 4%;}

/* cta 버튼 */
.form .submit{width: 80%; margin: 6.5% auto 0px;}
.form .submit input[type="image"]{width: 100%;}

.form .agBox{margin-top: 3%; font-size: 100%; font-weight: 600; letter-spacing: -0.8px; color: #51535f;}
.form .agBox a {font-weight: 800;}
.form .description{padding: 3% 0 10%; font-size: 90%; font-weight: 500; line-height: 1.5; letter-spacing: -0.7px; color: #51535f;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 65%; max-width: 500px; box-sizing: border-box; border-radius: 0.3em; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (max-width: 500px){
    .popup_box{border-radius: 20px 20px 0 0;}
    .form-group{gap: 5px; width: 80%;}
    .form .submit{width: 80%;}
    .agreeModalBox {padding: 12% 4% 5%; width: 95%;} /* 모달창 */
}
@media screen and (max-width: 415px){
}
@media screen and (max-width: 375px){
}


.full-height {height: calc(var(--vh, 1vh) * 100); height: 100dvh;}

</style>
<div class="overlay"></div>
<div class="agreeModalBox">
    <div class="closeBtn">X</div>          
    <div class="newAgreement">
        <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" target="_blank">개인정보처리방침</a></div>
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
<div id="wrap" class="full-height"> 

	<div class="container">		
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
		<div class="formContents"> 
            <section class="page" id="page-1">
                <div class="question_box">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
                    <div class="question">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
                    </div>
                </div>
                <div class="agBox">
                    <input name="agBox" type="checkbox" checked value="Y">
                    개인정보 처리 방침 <a href="#" class="agree_txt">[자세히 보기]</a>
                </div>
                <div class="btn_box">
                    <div class="img-area btn_agree"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
                </div>
                <div class="description">
                    <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 : ${resVo.target} </span>
				</div>
			</section>

            <section class="page" id="page-2">
                <div class="question_box">
                    <div class="question">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                    </div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="서울"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                        <label><input type="radio" name="tadd1" value="경기"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                        <label><input type="radio" name="tadd1" value="인천"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
                        <label><input type="radio" name="tadd1" value="그 외 지역" onclick="showPopup()"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_04.png"></label>
                    </div>
                </div>
                <div class="popup_box">
                    <div class="popup-overlay"></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/popup_01.png"></div>
                </div>
			</section>

			<section class="page" id="page-3">
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
					<div class="q_select">
                        <label><input type="radio" name="tadd2" value="이마"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="radio" name="tadd2" value="정수리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
                        <label><input type="radio" name="tadd2" value="헤어라인"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_07.png"></label>
                        <label><input type="radio" name="tadd2" value="그 외"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_08.png"></label>
                    </div>
				</div>              
			</section>

			<section class="page" id="page-4">
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png"></div>
                </div>
                <div class="form-group">
                    <div class="item">
                        <input type="text" name="name" id="name" value="" class="inp" required="" autocomplete="off" placeholder="이름">
                    </div>
                    <div class="item">
                        <input type="tel" name="phone" id="phone" value="" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
                    </div>
                </div>
                
                <div class="submit"><input type="image" onclick="fnForm('form-1')" value="" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
			</section>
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
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>	 -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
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

    const $popup = $('#page-1 .popup_box');
    const $overlay = $('.overlay');
    const $page2Overlay = $('.popup-overlay');
    const $page2Popup = $('#page-2 .popup_box .img-area');
    const $agreeModal = $('.agreeModalBox');

    function goToNextPage(currentPageId) {
        const $current = $(currentPageId);
        $current.fadeOut(() => $current.next().fadeIn());
    }

    function showPopup(){
        $page2Overlay.fadeIn();
        $page2Popup.fadeIn();
    }

    function resetRadio(name) {
        $(`input[name="${name}"]`).prop('checked', false).siblings('img').attr('src', (_, src) => src.replace('_on', '_off'));
    }

    $('input[name^="tadd"]:radio').on('click', function () {
        const name = $(this).attr('name');
        const $img = $(this).siblings('img');
        $(this).closest('.q_select').find('img').each((_, el) => {
            $(el).attr('src', $(el).attr('src').replace('_on', '_off'));
        });
        $img.attr('src', $img.attr('src').replace('_off', '_on'));
    });

    $('.btn_disagree').on('click', () => {
        alert('미동의 시 설문에 참여 하실 수 없습니다.');
        // $popup.animate({ bottom: '-100%' }, 500, () => {
        //     $overlay.fadeOut();
        //     resetRadio('add1');
        // });
    });

    $('.btn_agree').on('click', () => {
        goToNextPage('#page-1');
    });

    // add1 처리
    $('input[name="tadd1"]').on('click', function () {
        if (this.value === '그 외 지역') {
            showPopup();
            setTimeout(() => {
                $page2Overlay.fadeOut();
                $page2Popup.fadeOut();
                resetRadio('add1');
            }, 2000);
        } else {
            goToNextPage('#page-2');
        }
    });
    // add2 처리
    $('input[name="tadd2"]').on('click', function () {
        goToNextPage('#page-3');
    });

    $('.agree_txt').on('click', () => {
        $agreeModal.fadeIn();
        $overlay.fadeIn();
    });

    $('.agreeModalBox .closeBtn').on('click', () => {
        $agreeModal.fadeOut();
        $overlay.fadeOut();
    });

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);

		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		if (!selectedRadio2) {
			alert("설문 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		}
		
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
			,'add2': '설문2'
			// ,'add3': '설문3'
			// ,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>