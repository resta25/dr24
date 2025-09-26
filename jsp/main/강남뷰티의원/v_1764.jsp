<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {font-family: 'GmarketSansMedium'; src: url('https://cdn.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff'); font-weight: normal; font-style: normal;}
#wrap {font-family: 'noto sans kr'; background: #fff; overflow: hidden;}
.formContents {padding: 5% 5% 0; background: #ffccb5;}
.formContents > .img-area {margin-bottom: 5%;}

/* 상단 타이머 */
.img-container {position: relative;}
/* count */
.today > span{position:absolute; bottom: 31.5%; left: 12.5%; font-size: 315%;font-weight:700;color: #226546; font-family: 'GmarketSansMedium', sans-serif;}
.count {font-size: 288%; font-family: 'GmarketSansMedium', sans-serif; font-weight: 700; line-height: 0.93; text-align: center; color: #fff; letter-spacing: -1.5px; display: flex; width: 47.5%;}
.count span {font-weight: 700; font-family: 'GmarketSansMedium', sans-serif; width: 25%; display: block; position: absolute; top: 12%;}
.count #days {left: 16%;}
.count #hours {left: 30%;}
.count #minutes {right: 30.5%;}
.count #second {right: 16%;}

.user_box {}
.user-top {display: flex; justify-content: space-between; padding-bottom: 2%;}
.formContents .user_info {display: flex; align-items: center; gap: 1.2rem;}
.formContents .user_info .title {font-size: 150%; font-weight: 700; display: block; width: 37%; text-align: right;}
.formContents .user_info input { background: #fff; font-size: 130%; border: solid 1px #000; padding: 0.8em;}
.formContents .user_info input::placeholder {color: #9d9d9d; font-size: 100%;}

.formContents .user-top .user_info {width: 50%;}
.formContents .user-bottom .user_info .title {width: 15%;}


.form .agBox {margin: 3% auto;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {background: #fff;}
.form .description {margin: 5% 0;}

/* 결과영역 */
.result-box {position: relative;}
#result {position: absolute; bottom: 23%; left: 10%; font-size: 150%;}
.form .submit {display: flex; gap: 2%; position: absolute; top: 15%; left: 50%; transform: translateX(-50%); width: 85%;}
.form .submit input[type="image"] {width: 49%;}

/* 이벤트기간, 안심문구, 대상 */
.description {text-align: center; background: #ffccb5; padding-bottom: 5%;}
.description p {margin: 0; padding: 0;}
.description p,
.description span,
.description .ad_txt {font-size: 80%;}

/* 실시간 신청 현황 */
.sign_wrap { overflow: hidden; background-color: #fff; padding: 0 0 5%;}
.sign_wrap .title {width: 40%; margin: 5% auto;}
.subscribe_title {font-size: 250%; font-weight: 700; letter-spacing: -1px; text-align: center; width: 100%; margin: 0 auto; padding: 3% 0;}
.sign {padding: 5% 0; display: flex; gap: 3%;width: max-content;}
.subscribe:not(.roll) {background: none; display: flex; gap: 2%; padding: 0; animation: slide 30s linear infinite; flex-shrink: 0; width: max-content;}
.subscribe:not(.roll) .content {border-radius: 0.8em; background-color: #e3e3e3; flex-shrink: 0; border-bottom: none; padding: 1.5em;}
.subscribe:not(.roll) .content .msg {margin-bottom: 3%; font-size: 125%;}


/* 실시간 신청 현황(롤링) */
.subscribe-bottom {position: relative;}
.subscribe_container {background: #f1f1f1; width: 85%; margin: 5% auto; padding: 3%; border-radius: 0.8em;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}
.subscribe_bg {background-color:#1c1c34 ;}
.subscribe.roll {height: 210px; overflow: hidden; padding: 0; background: #fff; border-radius: 0.8em; position: absolute; top: 37%; left: 50%; transform: translateX(-50%); width: 80%; }
.subscribe.roll .content {padding: 0; display: flex; align-items: center; font-size: 100%; margin: 1% 0; justify-content: space-between; border-bottom: 1px solid #f3f3f3;}
.subscribe.roll .content > div {width: calc(100% / 4);}
.subscribe.roll .content .date {text-align: right;}
.subscribe.roll .content > div:last-child {margin-right: 0;}
.subscribe.roll .content:last-child {font-size: 100%;}

/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}

@media screen and (max-width: 720px){
    .count {font-size: 230%;}
}
@media screen and (max-width: 470px){
    .count {font-size: 180%;}
}
@media screen and (max-width: 430px){
    .q_select {font-size: 1.4em;}
    .timer_box {font-size: 1.4em;}
    .formContents {padding: 3%}
    .count {top: 37%; font-size: 150%;}
    .formContents .user_box {padding: 0;}
    .formContents .user_info {gap: 0.5rem;}
    .formContents .user_info .title {font-size: 100%; width: 35%;}
    .formContents .user_info input {font-size: 120%;}

    .formContents .user_info .title {width: 56%;}
    .formContents .user-bottom .user_info .title {width: 20%;}
    
    .subscribe_title {font-size: 150%;}
    .subscribe.roll {height: 125px;}
    .subscribe.roll .content > div {width: auto;}
    #result {font-size: 100%;}
}
@media screen and (max-width: 395px){
    .timer_box span {top: 13%;}
}

@media screen and (max-width: 375px){
    .timer_box span {top: 18%;}
    .subscribe.roll {height: 115px;}
}


</style>
<div id="wrap"> 

    <div class="img-container">
        <div class="img-area">
            <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg">
            <div class="count"><span id="days"></span><span id="hours"></span><span id="minutes"></span><span id="second"></span></div>
        </div>
        <!-- 신청자 현황 -->
        <div class="sign_wrap">
            <div class="img-area title"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
            <div class="subscribe_group marquee__group subscribe"></div>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
    </div>

    <div class="form">
        <form id="form-1" method="POST"  accept-charset="utf-8">
		<div class="formContents">
            <div class="user_box">
                <div class="user-top">
                    <div class="user_info">
                        <span class="title">이름</span>
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름"> <!-- 이름 -->
                    </div>
                    <div class="user_info">
                        <span class="title">나이</span>
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이"> <!-- 나이 -->
                    </div>
                </div>
                <div class="user-bottom">
                    <div class="user_info">
                        <span class="title">전화번호</span>   
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호"> <!-- 연락처 -->
                    </div>
                </div>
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

            <div class="result-box">
                <div class="img-area "><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
                <span id="result"></span>
                <script>$('input[name="name"]').keyup(function(){$("#result").text($('input[name="name"]').val());});</script>
                <div class="submit">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                </div>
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

    <div class="subscribe-bottom">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
        <div class="subscribe roll"></div>
    </div>
    <div class="description">
        <p id="event-period"></p>
        <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
        <span>대상 : ${resVo.target}</span>
    </div>

	<div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`);

        // 타이머
        var display = document.querySelector('#timer');
        var now = new Date();
        // 이번 달의 마지막 날 자정
        var endOfMonth = new Date(now.getFullYear(), now.getMonth() + 1, 0, 23, 59, 59, 999);
        // 남은 시간 계산 (밀리초)
        var timer = endOfMonth.getTime() - now.getTime();
        startTimer(timer, display);
	});

    let today = new Date()
    let Year = today.getFullYear()
    //댓글마퀴
    function returnComment(resultData, meoreData){
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in data) {
                if(!$(obj).hasClass('roll')){
                    var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                        html += '<div class="msg">'+ '신청했습니다~' +'~</div>';
                        html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
                        html += '	<div class="date">'+ data[v].regDate +'</div>';
                        html += '</div>';
                } else {
                    var statusText = '신청완료'
                    var backgroundClass = statusText === '신청완료' ? 'color-bg' : '';
                    var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                        html += '	<div class="name">'+ data[v].name + '</div>';
                        html += '   <div class="text ' + backgroundClass + '">' + statusText + '</div>'; 
                        html += '	<div class="phone">'+ data[v].phone + '</div>';
                        html += '	<div class="date">'+ Year + '-' + data[v].regDate +'</div>';
                        html += '</div>';
                }
                $(obj).append(html);
            }
        });
    }

    // 댓글 더보기
    // function returnComment(resultData, meoreData){
    //     var today = new Date();   
    //         var month = today.getMonth() + 1;
    //         var dateNum;
    //     $('.subscribe').each(function(idx,obj) {
    //         var data = resultData;
            
    //         for(v in resultData) {
    //             var html  = '<div class="content" data-id="'+ data[v].seq +'">';
    //                 html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
    //                 html += '	<div class="msg">'+ data[v].memo +'</div>';
    //                 html += '	<div class="date">'+ data[v].regDate +'</div>';
    //                 html += '</div>';
                
    //             $(obj).append(html);
    //         }
    //     });
    // }

    setInterval(function(){
        $('.subscribe.roll .content:first').slideUp(function(){
            $(this).show().parent().append(this)
        })
    },2000);

    // 타이머 함수
    function startTimer(duration, display) {
        var start = Date.now();
        var end = start + duration;
        var timerInterval = setInterval(function () {
        var remaining = end - Date.now();

            if (remaining <= 0) {
                clearInterval(timerInterval);
                $('#days').text("00");
                $('#minuts').text("00");
                $('#second').text("00");
                return;
            }

            var days = Math.floor(remaining / (1000 * 60 * 60 * 24));
            var hours = Math.floor((remaining % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            var minutes = Math.floor((remaining % (1000 * 60 * 60)) / (1000 * 60));
            var seconds = Math.floor((remaining % (1000 * 60)) / 1000);

            // 두 자리수 포맷
            days = days < 10 ? "0" + days : days;
            hours = hours < 10 ? "0" + hours : hours;
            minutes = minutes < 10 ? "0" + minutes : minutes;
            seconds = seconds < 10 ? "0" + seconds : seconds;

            // 타이머 표시
            $('#days').text(days);
            $('#hours').text(hours);
            $('#minutes').text(minutes);
            $('#second').text(seconds);

        }, 1000); // 1초마다 갱신
    }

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
		
		validateForm(procForm, required);
	}
</script>