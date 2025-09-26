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
.form_inner {background: #292929; padding: 5% 8% 10%}
.notice {color:#fffc00; text-align: center; padding-bottom: 5%; font-size: 130%;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {}
.formGroup .user_info {display: flex; align-items: center; margin-bottom: 3%;}
.legend {padding-bottom: 2%; font-weight: 700; color: #fff; font-size: 150%; width: 25%;}
.legend::after {display: inline-block; content: '*'; color: #22ab41; position: relative; top: -2px; left: 2px;}
.formGroup .user_info input {padding: 2%; font-size: 150%; color: #fff; background: #353535; border: 1px solid #757575; border-radius: 0.5rem;}
.form .submit input[type="image"] {width: 100%;}
.question_box {display: flex; align-items: center;}
.question_box .q_select {background: #353535; color: #fff; font-size: 150%; padding: 2%; padding-right: 0; border-radius: 0.5rem; width: 100%;}
/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto; color: #fff;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {margin-top: 2%; color: #fff; margin: 5%;}

/* 개인정보 처리방침 */
.form input[type="checkbox"] + span:after {border-color: #fff;}

/* 실시간 신청 현황 */
.subscribe_container {background: #f1f1f1; width: 85%; margin: 0 auto 5%; padding: 3%; border-radius: 0.8em;}
.subscribe_container .txt {font-size: 200%; font-weight: 700; text-align: center; padding: 2%; padding-top: 0;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}
.subscribe {height: 250px; overflow: hidden; padding: 2% 5%; background: #fff; border-radius: 0.8em; font-family: 'noto sans kr';}
.subscribe_bg {background-color:#1c1c34 ;}
.subscribe .content {padding: 0; display: flex; align-items: center; font-size: 100%; margin: 1% 0; justify-content: space-between; border-bottom: 1px solid #f3f3f3;}
.subscribe .content > div {width: calc(100% / 4);}
.subscribe .content > div:first-child {width: 50%;}
.subscribe .content .date {text-align: right;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content:last-child {font-size: 100%;}
.subscribe .content .text { text-align: center; width: 20%;}
.color-bg { background-color: #b4fcff; font-weight: 700; border-radius: 1em; }

/* 비디오 영역 */
.video_container {padding-top: 54.68%; position: relative;}
#location {width: 100%; position: absolute; top: 0; left: 0;}

@media screen and (max-width: 500px){
    #wrap {padding-bottom: 15%;}
    .form_inner {padding: 5%;}
    #timer {font-size: 100%; top: 50%; right: 30%;}
    .subscribe {height: 200px;}
    .subscribe .content, .subscribe .content:last-child{font-size: 80%;}
    .formGroup .user_info input, .question_box .q_select {font-size: 120%;}
    .subscribe_container .txt {font-size: 150%;}
    .legend {font-size: 120%;}
    .day_container {font-size: 130%;}
    #count {font-size: 150%; right: 20%;}
    .notice {font-size: 80%;}
}
</style>

<div id="wrap"> 
    <div class="img-area">
        <!-- <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"> -->
        <!-- <span id="count"></span> -->
    </div>
    <div class="img-area pc-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01_pc.jpg"></div>
    <div class="img-area pc-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02_pc.gif"></div>
    <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif"></div>
    <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
    <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.gif"></div>
    <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.gif"></div>
    <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.gif"></div>
    <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_07.gif"></div>
    <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_08.gif"></div>

    <div class="subscribe_container is_mo">
        <div class="txt">실시간 신청현황</div>
        <div class="subscribe" data-limit="10"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="form_inner">
            <div class="notice">※ 저렴한 제품으로 일시적인 효과가 목적이신 분은 해당 페이지를 나가주세요.</div>
			<div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required autocomplete="off" >
                </div>
                <div class="user_info user_age">
                    <span class="legend">나이</span>
                    <input type="tel" name="age" id="age" value="" class="inp" required="" autocomplete="off" maxlength="2">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11">
                </div>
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


            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
        
            <div class="description">
                <p id="event-period"></p>
                <div class="ad_txt">안심하세요! 본사에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target">대상 : ${resVo.target}</span>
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

    <div class="img-area fixed db_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(function() {
        var isMobile = /Mobi|Android|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i.test(navigator.userAgent);

        if (isMobile) {
            $('.pc-img').hide();
            $('.is_pc').hide();
            $('.mo-img').show();
            $('.is_mo').show();
            $('.form').removeClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.form_inner').removeClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.notice').removeClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.formGroup').removeClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
        } else {
            $('.mo-img').hide();
            $('.is_mo').hide();
            $('.pc-img').show();
            $('.is_pc').show();
            $('.db_btn').hide();
            $('#wrap').css('padding-bottom', '0');
            $('.form').addClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.form_inner').addClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.notice').addClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.formGroup').addClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가

            // PC일 때 버튼 이미지 파일명을 pc_btn_newSb_01.png 형식으로 변경
            $('.submit input[type="image"]').each(function () {
                var currentSrc = $(this).attr('src');

                // 파일명 추출
                var fileName = currentSrc.split('/').pop(); // btn_newSb_01.png
                var newFileName = fileName.replace(/^btn_newSb/, 'btn_newSb_pc');

                // 디렉토리 경로 + 새 파일명으로 src 재설정
                var newSrc = currentSrc.replace(fileName, newFileName);
                $(this).attr('src', newSrc);
            });
        }
    });

    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`); // 댓글 관련 함수
	});

    // 댓글 더보기
    function returnComment(resultData, meoreData){
        var today = new Date();   
            var month = today.getMonth() + 1;
            var dateNum;
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in data) {
                var statusText = '신청완료'
                var backgroundClass = statusText === '신청완료' ? 'color-bg' : '';
                var html  = '<div class="content" data-id="'+ data[v].eid +'">';
                    html += '	<div class="name">'+ data[v].name + '</div>';
                    // html += '	<div class="add1">'+ data[v].add1 +'</div>';
                    html += '   <div class="text ' + backgroundClass + '">' + statusText + '</div>'; 
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '</div>';
                $(obj).append(html);
            }
        });
    }

    setInterval(function(){
        $('.subscribe .content:first').slideUp(function(){
            $(this).show().parent().append(this)
        })
    },2000);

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
		// let selectedRadio1 = procForm.querySelector('select[name="tadd1"]');
		// if (!selectedRadio1) {
		// 	alert("고민사항을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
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
			// ,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForms(procForm, required);
	}
</script>