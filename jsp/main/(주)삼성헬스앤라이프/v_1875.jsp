<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
font-family: 'GmarketSansMedium';
src: url('https://fastly.jsdelivr.net/gh/projectnoonnu/noonfonts_2001@1.1/GmarketSansMedium.woff') format('woff');
font-weight: normal;
font-style: normal;
}
#wrap {font-family: 'noto serif'; background: #fff;}

/* 고정버튼 */
.fixed {position: absolute; z-index: 9; bottom: 2%; right: 2%; cursor: pointer; width: 20%; margin-right: 2%;}

#location {width: 100%;}

/* 상단 db 버튼영역 */
.db-btn-box {display: flex; align-items: center; justify-content: space-between; padding-bottom: 5%; width: 92%; margin: 0 auto; border-bottom: 1px solid #acacac;}
.db-btn-box img { height: 100%;}
.db-btn-box .left {width: 60%;}
.db-btn-box .right {display: flex; align-items: center; justify-content: flex-end; width: 40%;}
.db-btn-box .right img {display: block; cursor: pointer;}
.db-btn-box .right img:last-child {margin-left: 4%;}

/* 하단 form-inner */
.form_inner {background: #FFF; padding: 5% 8% 10%; border-top: 2px solid #ddd;}
.notice {color:#fffc00; text-align: center; padding-bottom: 5%; font-size: 130%;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup .user_info {display: flex; align-items: center; margin-bottom: 1%;  border: solid 1px #bebebe; border-radius: 0.8em; padding: 2% 3%;}
.user_info .legend {font-weight: 700; font-size: 250%; width: 25%; color: #4b4b4b;}
.formGroup .user_info input {font-size: 150%;}

.form .submit input[type="image"] {width: 100%;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {margin-top: 2%; margin: 5%;}

.bg {padding-bottom: 10%;}

/* 플로팅 버튼 */
.floating_btn{position: fixed; z-index: 999; bottom: 30%; left: 49%; width:100%; max-width: 818px; transform: translateX(-50%);}
.floating_btn a {display: block; position: absolute; right:0; width: 20%; max-width: 177px; z-index: 99; cursor: pointer;}
.floating_btn a > img {width:100%;}

/* 하단 플로팅 버튼 */
.floating_box{position: fixed; z-index: 2; width: 100%; max-width: 818px; bottom: 0; left: 50%; transform: translateX(-50%);}
.floating_box a{display: block;}


@keyframes animate__bounce { 50% {bottom: 25%;} }

@media screen and (max-width: 500px){
    #wrap {padding-bottom: 20%;}
    .form_inner {padding: 5%;}
    .formGroup .user_info input {font-size: 120%;}

    .db-btn-box img {width: 50%;}
    .db-btn-box .right {width: 35%;}
    .user_info .legend {font-size: 150%;}
    .fixed {right: 3%; width: 20%;}
}
</style>
<div id="wrap">
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    <div class="db-btn-box">
        <div class="left"><img src="//static.resta.co.kr/event/v_${eventSeq}/profile.png"></div>
        <div class="right">
            <img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
            <img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
            <img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_03.png">
        </div>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.jpg"></div>
    <div class="video-box">
        <video id="location" playsinline autoplay loop muted src="//static.resta.co.kr/event/v_${eventSeq}/video.mp4" type="video/mp4"></video>
        <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_07.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_08.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_09.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_10.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_11.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_12.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_13.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_14.gif"></div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
			<div class="formGroup">
                <div class="user_info name">
                    <span class="legend">이&nbsp;&nbsp;&nbsp;름</span>
                    <input type="text" name="name" id="name" class="inp" required autocomplete="off">
                </div>
                <div class="user_info age">
                    <span class="legend">나&nbsp;&nbsp;&nbsp;이</span>
                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2">
                </div>
                <div class="user_info phone">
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
                <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <div class="ad_txt">안심하세요! 본사에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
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
    
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_15.jpg"></div>
    <div class="bg"></div>
    
    <div class="container">
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div> -->
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>

    <!-- <div class="img-area fixed db_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/fab_01.png"></div> -->
    <!-- 플로팅 버튼 -->
	<div class="floating_btn">
        <a href="javascript:void(0);">
            <img src="//static.resta.co.kr/event/v_${eventSeq}/fab_01.png">
        </a>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});
    
    //db단으로 이동 클릭 이벤트
    // $('.db_btn, .right img').on('click', function () {
    //     const formOffset = $('.form_inner').offset().top;
    //     $('html, body').animate({
    //         scrollTop: formOffset
    //     }, 500); // 0.5초 동안 스크롤 이동
    // });
    // 플로팅 버튼 클릭시 db단으로 이동
    $('.floating_btn').on('click', function(){
        const target = $('.form_inner').offset().top;
        // console.log(target);
        $('html, body').animate({ scrollTop: target }, 500);
    });

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		// if (!selectedRadio2) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		// }

		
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
			// ,'add1': '설문'
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}

</script>