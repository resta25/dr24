<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
font-family: 'GmarketSansMedium';
src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff');
font-weight: normal;
font-style: normal;
}
#wrap {padding-bottom: 10%; font-family: 'noto serif'; background: #fff;} 

/* 고정버튼 */
.fixed {position: fixed; z-index: 9; bottom: 0%; cursor: pointer;}

/* 타이머 */
#count {font-size: 300%; font-family: 'GmarketSansMedium'; font-weight: 700; color: #ff2a00; position: absolute; top: 57%; transform: translateY(-50%); right: 19%; text-align: center;}

/* 하단 form-inner */
.form_inner {background: #FFF; padding: 5% 8% 10%; border-top: 2px solid #ddd;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {}
.formGroup .user_info {display: flex; flex-direction: column; align-items: flex-start; margin-bottom: 3%;}
.legend {padding-bottom: 2%; font-weight: 700; font-size: 150%; width: 25%;}
.legend::after {display: inline-block; content: '*'; color: #e90001; position: relative; top: -2px; left: 2px;}
.formGroup .user_info input {padding: 2%; font-size: 150%;  border-radius: 0.5em; border: solid 1px #757575; background-color: #efefef;}
.form .submit input[type="image"] {width: 100%;}
.question_box {display: flex; flex-flow: column; }
.question_box .q_select {font-size: 150%; border-radius: 0.5em; border: solid 1px #757575; background-color: #efefef; padding: 2%; padding-right: 0; border-radius: 0.5rem;}
/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {margin-top: 2%; margin: 5%; width: 100%;}

.text-box {padding: 0 3%;}
.text-box p {font-size: 200%; word-break: keep-all;}

.notice {text-align: center; font-size: 130%; padding-bottom: 3%;}

/* pc버전 db영역 */
.form_inner.pc {background: #292929;}
.form_inner.pc .legend {color: #fff;}
.form_inner.pc .legend::after {color: #20ab41;}
.form .form_inner.pc .agBox {color: #fff;}
.form .form_inner.pc input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}
.form .form_inner.pc .description {color: #fff;}
.form .form_inner.pc .question_box .q_select,
.form .form_inner.pc .formGroup .user_info input {background: #353535; color: #fff; border: 1px solid #757575;}
.form .form_inner.pc .notice {color: #fff;}

@media screen and (max-width: 500px){
    #wrap {padding-bottom: 15%;}
    .form_inner {padding: 5%;}
    .formGroup .user_info input, .question_box .q_select {font-size: 120%;}
    .legend {font-size: 120%;}
    .text-box p {font-size: 130%;}
    .notice {font-size: 75%;}
}
</style>

<div id="wrap"> 
    <div class="mo-img">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
        <div class="text-box">
            <p>성기능 저하, 왜 생길까?</p>
            <p>성기능 저하는 다양한 원인으로 발생한다.  대표적인 요인은 호르몬 변화,
            특히 남성호르몬인 테스토스테론의 감소다. 한국남성의학회에 따르면,
            40세 이후 남성의 테스토스테론 수치는 매년 약 1%씩 감소하는 것으로 알려져 있다.</p>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
        <div class="text-box">
            <p>조용한 고민, 그러나 흔한 문제</p>
            <p> 대부분의 남성들은 성기능 저하를 민감하게 받아들이고,  
                쉽게 말하지 못하는 경향이 있다. 그러나 전문가들은 <b>“이를 단순히 나이 탓으로 넘기기보다 적극적으로 관리해야 한다”</b>고 강조한다.
            </p>
            <p> 대한비뇨기과학회는 <b>40대 이상 남성의 약 40%가 다양한 형태의 성기능 문제를 경험한</b>다고 추산한다. 이 중 많은 이들이 치료나 상담을 받지 않고 방치하고 있는 것으로 나타났다.
            </p>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
        <div class="text-box">
            <p>해결책은?</p>
            <p>나이가 들수록 자연스럽게 저하되는 에너지와 활력. <b>본 제품은 전립선 건강에 도움을 줄 수 있는 기능성 성분을 포함</b>하고 있어, 
            중년 이후 남성 건강 관리에 도움을 줄 수 있습니다.</p>
            <p><b>특허 부원료 ‘HSW-1’과 엄선된 천연 성분을 담은 삼성제약의 남성 건강기능식품.</b><b>하루 2알, 총 2,000mg 함량</b>으로 중년 이후의 활력을 다시 채워줍니다.</p>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.gif"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_07.gif"></div>
    </div>
    <div class="pc-img">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/pc_event_main_01.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/pc_event_main_02.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/pc_event_main_03.gif"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
        <div class="form_inner">
			<div class="formGroup">
                <!-- <div class="notice">※ 저렴한 제품으로 일시적인 효과가 목적이신 분은 해당 페이지를 나가주세요.</div>  -->
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름을 입력해주세요.">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요.">
                </div>
			</div>
            <div class="question_box">
                <span class="legend">고민사항</span>
                <select class="q_select" name="tadd1" required>
                    <option value="고민사항" disabled>고민사항</option>
                    <option name="" value="남성 기능 고민" selected>남성 기능 고민</option>
                    <option name="" value="자신감 회복">자신감 회복</option>
                    <option name="" value="신체 활력">신체 활력</option>
                    <option name="" value="지구력 증진">지구력 증진</option>
                    <option name="" value="빈뇨, 잔뇨감">빈뇨, 잔뇨감</option>
                </select>
            </div>

            <div class="agBox">
                <label><input name="agBox" type="checkbox" checked><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label><a href="#" class="btn-agreement">[자세히 보기]</a>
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


            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
        
            <div class="description">
                <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <div class="ad_txt">안심하세요! 본사에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span>대상 : ${resVo.target}</span>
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
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>

    <div class="img-area fixed db_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    $(function() {
        var isMobile = /Mobi|Android|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i.test(navigator.userAgent);

        if (isMobile) {
            $('.pc-img').hide();
            $('.mo-img').show();
        } else {
            $('.mo-img').hide();
            $('.pc-img').show();
            $('.db_btn').hide();
            $('#wrap').css('padding-bottom', '0');
            $('.form_inner').addClass('pc'); // PC일 때 form_inner에 pc 클래스 추가

            // PC일 때 버튼 이미지 파일명을 pc_btn_newSb_01.png 형식으로 변경
            $('.submit input[type="image"]').each(function () {
                var currentSrc = $(this).attr('src');

                // 파일명 추출
                var fileName = currentSrc.split('/').pop(); // btn_newSb_01.png
                var newFileName = fileName.replace(/^btn_newSb/, 'pc_btn_newSb');

                // 디렉토리 경로 + 새 파일명으로 src 재설정
                var newSrc = currentSrc.replace(fileName, newFileName);
                $(this).attr('src', newSrc);
            });
        }
    });

    // 상단 카운트
    $(document).ready(function () {
        const numbers = [27, 25, 21, 19, 18, 16, 14, 12, 11, 9, 7, 8, 6];
        const $count = $('#count');
        let index = 0;

        // 마지막 숫자 깜빡임 효과
        function blinkLastNumber() {
            setInterval(function () {
                $count.fadeToggle(300); // 0.3초 간격으로 깜빡임
            }, 600); // 깜빡임 주기
        }

        // 숫자 카운트다운 함수
        function countdown() {
            if (index < numbers.length) {
                // 숫자 표시
                $count.text(numbers[index] + "명");

                // 마지막 숫자일 때 깜빡임 효과 적용
                if (index === numbers.length - 1) {
                    blinkLastNumber();
                    return; // 멈춤
                }

                // 랜덤 시간 (1초 ~ 3초)
                const randomDelay = Math.floor(Math.random() * 2000) + 1000;

                // 다음 숫자로 이동
                index++;
                setTimeout(countdown, randomDelay);
            }
        }

        // 초기 실행
        countdown();
    });

    // db-btn 클릭시 db단 이동
    $('.db_btn').on('click',function(){
        const formOffset = $('.form_inner').offset().top;
        $('html, body').animate({
            scrollTop: formOffset
        }, 500); // 500ms 동안 스크롤 이동
    })

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector('select[name="tadd1"]');
		if (!selectedRadio1) {
			alert("고민사항을 선택해주세요.");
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
			// , 'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForms(procForm, required);
	}
</script>