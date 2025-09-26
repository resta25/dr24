<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}

* {font-family: 'Pretendard'; }
#wrap {background-color: #fff; font-size: 'Pretendard-Regular';}
.form {background: #fff; padding: 3.625rem 2.5rem 2.625rem;}
.point {color: #4077f6; font-weight: bold; }

/* 상단 타이머 */
.count{ width:100%; position: absolute; top:0; right: 0; font-weight:bold; color:#fff; height: 9.3125rem; display: flex; justify-content: flex-end; padding: 1.3125rem 4.9375rem 1.375rem 4.6875rem; column-gap: 0.5625rem; box-sizing: border-box; text-align: center;}
.count span {display: block; width: 5.6875rem; font-size: 2.875rem; font-weight: 700; padding-top: 1.6875rem; height: 100%; line-height: 1;
box-sizing: border-box;}

/* 설문 영역 */
.select_container {}
.select_container .brandSelect {display: flex;  gap: 2%; margin: 5% 0; padding: 0 5%;}
.select_container .brandSelect label {width: 50%;}
.select_container .brandSelect label img {width: 100%;}

.select_container .form_inner {padding: 3%; background: #c3e1ff; border-radius: 0.8em; display: none;}
.select_container .form_inner .select_box {display: none;}
.select_container .form_inner .cateSelect {display: flex; gap: 2%; padding: 0 10% 5%;  display: none;}
.select_container .form_inner .cateSelect label img{width: 100%;}

.select_container .form_inner .productBox {display: flex; align-items: center; justify-content: center; gap: 5%; display: none;}
.select_container .form_inner .productBox .productImg img {width: 100%;}
.select_container .form_inner .productBox .productSelect {display: flex; flex-flow: column;}
.select_container .form_inner .productBox .productSelect label img {width: 100%;}

/* db영역 */
.db_container {background: #fff; margin-top: 3%; border-radius: 0.8em; display: none;}
.db_container .img-area {padding: 5%;}
.db_container #result { font-size: 2em; text-align: center; line-height: 1.5;padding-top: 5%; letter-spacing: -1px;}
.db_container .user_info {background: #f2f2f2; padding: 3%; border-bottom-left-radius: 0.8em; border-bottom-right-radius: 0.8em;}
.db_container .user_info .user_input {display: flex; gap: 1%; margin-bottom: 3%;}
.db_container .user_info .user_input input {background: #fff; border: 1px solid #cfcfcf; border-radius: 0.5em; font-size: 1.4em; padding: 4%; text-align: center;}
.db_container .user_info .user_input input::placeholder {color: #a4a4a4;}
.question { margin-bottom: 3rem; font-size: 2.5rem; font-weight: 700; color: #000; letter-spacing: -0.1875rem;}
.q_select {display: flex; width: 100%; column-gap: 1.1875rem;}
.q_select label {width: 100%;}
.q_select img {display: block; width: 100%;}
.question_box_bottom {margin-top: 4.75rem;}

/* submit */
.submit {width: 95%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

.form .agBox {margin: 3% auto;}
.form .table_box {width: 100%;}

/* 안심문구, 이벤트기간, 대상 */
.form .description p,
.form .description span {font-size: 100%;}

/* 개인정보 처리방침 */
.agree_txt {display: block; text-align: center; margin-bottom: 3%;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 28%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 70%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(24, 23, 23, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}


.ad_txt {margin-top: 2.375rem; font-size: 0.8125rem; font-weight: 500; line-height: 1.31; letter-spacing: -0.65px; text-align: center; color: #555;}
.form .table_box table th {width: 9.9375rem; font-size: 1.875rem; text-align: left; font-weight: 600; letter-spacing: -0.1406rem; color: #7f7f7f;}
.form .table_box table th label {padding-left: 20%;}

#target {display: block; text-align: center; margin-top: 2.375rem;}

.submit2 {display: flex; column-gap: 1.1875rem;}
.submit2 input[type="image"] {width: calc((100% - 1.1875rem) / 2);}

/* 실시간 신청 현황 */
.subscribe {height: 150px; overflow: hidden; padding: 2% 5%; margin: 0 2% 2%;}
.subscribe_bg {background-color:#707070 ; padding-bottom: 3%;}
.subscribe_bg .subscribe_txt {font-size: 3em; color: #fff; text-align: center; font-weight: 700; padding: 3% 0;}
.subscribe .content {padding: 0; padding-bottom: 1%; display: flex;  border-bottom: 1px solid #ccc; margin: 1% 0; justify-content: space-between;}
.subscribe .content > div {margin-right: 8%;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content .text {border: 1px solid #9b9b9b;  text-align: center; width: 10%; border-radius: 1.5em; padding: 1% 4%;}
.subscribe .content .text:not(.yellow-bg) {color: #00842f;}
.yellow-bg {  color: #fff; background: #00842f;}

@media screen and (max-width: 430px){
	.db_container #result {font-size: 1.5em;}
	.form .description p, .form .description span {font-size: 70%;}
	.agree_txt {font-size: 70%;}
	.select_container .form_inner {padding: 3% 5%;}
	.db_container .user_info .user_input input {font-size: 1em;}
    .subscribe .content {font-size: 80%;}
    .subscribe .content > div {margin-right: 3%;}
    .subscribe .content .text {width: 12%;}
    .subscribe_bg .subscribe_txt {font-size: 2em;}
}
</style>
<!-- 개인정보처리방침 모달창 -->
<div class="agreeModalBox">
	<div class="closeBtn">X</div>          
	<div class="newAgreement">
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
</div>

<div id="wrap">

	<div class="container">
		<div class="img-area">
            <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg">
            <div class="count">
                <span class="day"></span>
                <span class="hour"></span>
                <span class="minute"></span>
                <span class="second"></span>
            </div>
        </div>
		<div class="img-area timer_box">
			<img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg">
		</div>
	</div>

	<div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8"> 

            <div class="question_box">
            <div class="question">1. 현재 고민 부위는?</div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="눈가주름"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                    <label><input type="radio" name="tadd1" value="눈꺼풀 처짐"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                    <label><input type="radio" name="tadd1" value="눈밑 지방"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                    <label><input type="radio" name="tadd1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
                </div>
            </div>

            <div class="question_box_bottom">
                <div class="question">2. 상안검 / 하안검 수술, 시술 경험이 있으신가요?</div>
                <div class="q_select">
                    <label><input type="radio" name="tadd2" value="첫수술"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_05_off.png"></label>
                    <label><input type="radio" name="tadd2" value="재수술"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_06_off.png"></label>
                </div>
            </div>

            <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>

            <div class="table_box rowBorder">
                <table>
                    <tbody>
                        <tr>
                            <th><label for="name">이름</label></th> <!-- 이름 -->
                            <td><input type="text" id="name" name="name" class="inp" required="" autocomplete="off"></td>
                        </tr>
                        <tr>
                            <th><label for="age">나이</label></th> <!-- 나이 -->
                            <td><input type="tel" id="age" name="age" class="inp" required="" autocomplete="off" maxlength="2"></td>
                        </tr>
                        <tr>
                            <th><label for="phone">전화번호</label></th> <!-- 전화번호 -->
                            <td><input type="tel" id="phone" name="phone" class="inp" required="" autocomplete="off" maxlength="11"></td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="agBox">
                <label>
                    <input type="checkbox" name="agBox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span>
                    <a href="#" class="btn-agreement">[자세히 보기]</a>
                </label>
            </div>
            <div class="agreement">
                <!-- <?php $privacy_url = $this->landing['homepage_url']?$this->landing['homepage_url']:$this->landing['agreement_url'];?> -->
                <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" target="_blank">개인정보처리방침 확인하러가기</a></div>
                <h3>개인정보처리방침</h3>
                <ol>
                    <li>개인정보 수집주체 : ${resVo.agent}</li>
                    <li>개인정보 수집항목 : ${resVo.objectItems}</li>
                    <li>개인정보 수집 및 이용목적 : ${resVo.agent}에서 ${resVo.objectName} 상담활용(문자)</li>
                    <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>
                </ol><br/>
                <h3>개인정보 취급 위탁</h3>
                <ol>
                    <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                    <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                    <br/>
                    <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                </ol>
            </div>

            <div class="submit2">
                <input type="image" onclick="fnForm(event, 'form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                <input type="image" onclick="fnForm(event, 'form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
            </div>

            <span id="target">대상 : ${resVo.target}</span>
            <div class="description">
                <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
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
	<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
    <!-- 신청자 현황 -->
	<div class="container">

        <!-- 신청자 현황 (접수중/접수완료) -->
        <div class="subscribe_bg">
            <div class="subscribe_txt">현재까지 신청자</div>
            <div class="subscribe" data-limit="10"></div>
        </div>

        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice_06.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer_07.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
        getComment(`${eventSeq}`);
	})

    function setFontSize(){
    const wrap = document.getElementById('wrap');
    const wrapWidth = wrap.offsetWidth;

    // #wrap의 width를 기준으로 font-size 설정
    document.documentElement.style.fontSize = (wrapWidth / 818) * 16 + 'px';
	}
	window.addEventListener('resize', setFontSize);
	setFontSize();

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

	// 개인정보처리방침
	$('.agree_txt').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
        $('.overlay').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        // $('.overlay').fadeOut();
        $('.agreeModalBox').fadeOut();
    });

	//설문 클릭시 이미지 on/off
	$('input[name*="tadd"]').on('click', function(){
		$('label', $(this).parents('.q_select')).each(function(i,t) {
			$('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
		});
		$('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
	});

    // Comment Start
    function returnComment(resultData, meoreData){
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in resultData) {
				var statusText = Math.random() < 0.5 ? '접수중' : '접수완료'; // 랜덤으로 '접수중' 또는 '접수완료' 선택
                var backgroundClass = statusText === '접수완료' ? 'yellow-bg' : ''; // '접수완료'일 경우에만 클래스 추가
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '	<div class="name">'+ data[v].name +'</div>';
                    html += '	<div class="phone">' + data[v].phone +'</div>'
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '    <div class="text ' + backgroundClass + '">' + statusText + '</div>'; // 랜덤 텍스트 및 클래스 적용
                    html += '</div>';
                $(obj).append(html);
			}
		});
	}
    // Comment End

    function fnForm(event, formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}
		
		let selectedRadio2 = procForm.querySelector('input[name="tadd2"]:checked');
		if (!selectedRadio2) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		}
		
		// let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`);
		// if (!selectedRadio3) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
		// }

		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문'
			,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>