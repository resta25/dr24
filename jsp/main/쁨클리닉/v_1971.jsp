<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {overflow: hidden;}

.form .formContents {padding: 2.5% 7%;}
.form .table_box {width: 100%;}

.form .submit {display: flex; gap: 2%; width: 100%;}
.form .submit input[type="image"] {width: 50%;}

.video_container {position: relative ; padding-top: 56%;}
#location {width: 100%; position: absolute; top: 0; left: 0; right: 0; bottom: 0;}

/* 타이머 */
.day_container {width:100%; position: absolute; top:30%; color:#fff; font-size: 250%; font-weight:bold;}
.day_container .day{position: absolute; left:45%;}
.day_container .hour{position: absolute; left:57.5%;}
.day_container .minute{position: absolute; left:69.3%;}
.day_container .second{position: absolute; left:81.2%;}

/* db단 입력칸 */
.form .formGroup {width: 90%; margin: 0 auto;}
.form .formGroup .table_box {}
.form .formGroup .table_box input {background-color: #fff; border: 1px solid #b7b7b7; border-radius: 0.8rem; padding: 3% 5%; font-size: 150%;}
.form .formGroup .table_box input:not(:last-child) {margin-bottom: 2%;}

/* marquee */
.marquee_wrapper {--space: 1rem; display: grid; align-content: center; gap: var(--space); padding: 0 0 3em 0; width: 100%; background-color: #fff;}
.marquee_wrapper .marquee {--duration: 20s; --gap: var(--space); display: flex; overflow: hidden; user-select: none; gap: var(--gap);}
.marquee_wrapper .marquee .marquee__group {flex-shrink: 0; display: flex; align-items: center; justify-content: space-around; gap: var(--gap); min-width: 100%; animation: scroll var(--duration) linear infinite;}

/* 실시간 신청 현황 */
.sign_wrap {width: max-content; overflow: hidden; background: #fff;}
.sign {padding: 1% 0; display: flex;}
.top_txt {font-size: 250%; font-family: 'noto sans kr'; font-weight: 700; text-align: center; padding: 2% 0;}
.subscribe {background: none; display: flex; gap: 1%; padding: 0; width: max-content; animation: slide 30s linear infinite;}
.subscribe:nth-child(2) {margin-left: 1%;}
.subscribe .content {border-radius: 0.8em; padding: 2em 1em; background-color: #efefef; flex-shrink: 0; border-bottom: none;}
.subscribe .content .msg {font-size: 130%; padding: 5% 0; font-family: 'noto sans kr';}
.subscribe .content .name {font-family: 'noto sans kr';}
.subscribe .content .date {font-family: 'noto sans kr';}

/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}

@media screen and (max-width: 768px) {
    .day_container {font-size: 4.5vw;}
	.form .question_box .q_select label{font-size: 4vw;}
    .subscribe .content {width: 250px;}

    .subscribe .content {font-size: 2.5vw;} /* 신청자 현황 */
}

@media screen and (max-width: 480px) {
    .subscribe .content {width: 170px;}
}

@media screen and (max-width: 390px) {
    .subscribe .content {width: 150px;}
    .form .formGroup .table_box input {font-size: 120%;}
}

@media screen and (max-width: 375px) {
    .subscribe .content {width: 130px;}
}

</style>
<div id="wrap"> 
	<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>

    <div class="video_container">
        <video id="location" playsinline="" muted="" loop="" src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
        <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
    </div>

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
    <div class="img-area">
        <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png">
        <div class="day_container">
            <span class="day"></span>
            <span class="hour"></span>
            <span class="minute"></span>
            <span class="second"></span>
        </div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

		<div class="formContents">
			<div class="description top">
                <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를<br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
			</div>
			<div class="formGroup">
				<div class="table_box">
                    <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름">
                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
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
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
                </div>
			</div>
			<div class="description bottom">
                <p id="event-period">이벤트 기간 :<?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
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

    <!-- 신청자 현황 -->
    <div class="sign_wrap">
        <div class="container sign">
            <div class="subscribe_group marquee__group subscribe"></div>
        </div>
    </div>

    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.png"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`); 
	});

    //댓글 마퀴
    function returnComment(resultData, meoreData){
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
        });
    }

    // 한달 타이머
    function remainedTime() {
        var now = new Date();
        var end = new Date(now.getFullYear(),now.getMonth(),now.getDate());
        var open = new Date(now.getFullYear(),now.getMonth()+1,1);

        var nt = now.getTime();
        var ot = open.getTime();
        var et = end.getTime();
    
        sec = parseInt(ot - nt) / 1000;
        day = parseInt(sec / 60 / 60 / 24);
        sec = (sec - (day * 60 * 60 * 24));
        hour = parseInt(sec / 60 / 60);
        sec = (sec - (hour * 60 * 60));
        min = parseInt(sec / 60);
        sec = parseInt(sec - (min * 60));

        if (day < 10) {day = "0" + day;}
        if (hour < 10) {hour = "0" + hour;}
        if (min < 10) {min = "0" + min;}
        if (sec < 10) {sec = "0" + sec;}

        $(".day").html(day);
        $(".hour").html(hour);
        $(".minute").html(min);
        $(".second").html(sec);
    }
    setInterval(remainedTime, 1000);

    function fnForm(formId){
        /* form 자동 처리 방지 */
        event.preventDefault();
        /* form id로 proc */
        let procForm = document.getElementById(formId);
	
        // let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
        // if (!selectedRadio1) {
        //     alert("설문1 항목을 선택해주세요.");
        //     return;
        // } else {
        //     procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
        // }
        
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
            // ,'add1': '설문1'
            // ,'add2': '설문2'
            // ,'add3': '설문3'
            ,'agBox': '개인정보'
        };
        
        validateForm(procForm, required);
    }
</script>