<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
/* 공통 */
.page:not(#page-1){display:none;}
#wrap { max-width: 600px; background: #62d44b; font-family: 'Pretendard-Regular'; letter-spacing: -1px; overflow: hidden;}
.form {background: transparent; display: flex; flex-direction: column; height: calc(100vh - 5.688rem);}
.form .formContents {flex-grow: 1;}
.next-btn {margin: 0 auto; width: 50%; cursor: pointer;}
.next-btn img {width: 100%;}
.full-height {height: calc(var(--vh, 1vh) * 100); height: 100dvh;}

/* 상단 타이머 */
.count-box {position: absolute; top: 15%; left: 50%; transform: translateX(-50%); width: 100%; padding: 0 2.375rem; box-sizing: border-box;}
.count-box span {position: absolute; color: #fff; font-size: 2.3rem; font-weight: 700;}
#days {left: 41.2%;}
#hours {left: 55.5%;}
#mins {left: 69.5%;}
#secs {left: 83.2%;}


/* 신청현황 롤링 */
.comments{position: absolute; top: 8%; width: 34.5%; right: 6.9%; border: none; height: 35.5%; padding: 0; background-color: transparent;}
.comments .box {height:45%;}
.comments .box .cnt{background: #24c13a; padding:6% 10%;}
.comments .box .list{ width:100%; text-align: center; margin: 0; padding: 0;}
.comments .box .list li{font-size:1em; border-bottom: 0; padding: 10px 0;}

/* 첫번째 페이지 */
#page-1 {}
#page-1 .next-btn {width: 100%;}
#page-1 > .img-area:nth-child(1) {margin-bottom: 5%; padding: 0 5%;}
#page-1 .question_box .img-area:nth-child(1) {padding: 0 10%;}
#page-1 .img-area:nth-child(2) {margin-bottom: 5%;}
#page-1 .question {font-size: 150%; text-align: center; font-weight: bold; color: #9a9a9a;}
#page-1 .inputBox input {background: #f1f1f1; border: 1px solid #aaaaaa; font-size: 150%; padding: 3% 0; text-align: center; border-radius: 0.8rem; margin: 3% 0;}
#page-1 .inputBox input::placeholder {color: #9a9a9a;}

/* 두번째 페이지 */

#page-2 .img-area:nth-of-type(2) {width: 90%; margin: 5% auto;}

/* 설문 영역 */
.q_select {display: flex; background: #f5f2df; padding: 5% 8%; border: 4px solid #fff; border-radius: 1em; width: 75%; flex-flow: row wrap; margin: 5% auto;}
.q_select label {width: 50%;}
.q_select label span {font-size: 170%; display: block; margin-bottom: 2%;}
.form input[type="radio"] + span:before {border-radius: 0; border-color: #000;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #ff5400;}
/* db 영역 */
.db-box {}
.db-box .db-inner {padding: 5% 5% 0;}
.db-box .db-inner .top {display: flex; width: 100%; gap: 1%; margin-bottom: 1%;}
.db-box .db-inner .top .user-info {width: 50%;}
.db-box .db-inner .bottom {}
.db-box .db-inner .user-info {background: #fff; border-radius: 0.5em; padding: 3% 2%; display: flex; align-items: center;}
.db-box .db-inner .user-info .title {font-size: 110%; color: #5f5f5f; width: 19%;}
.db-box .db-inner .user-info input {font-size: 110%;}

/* 이벤트기간, 대상, 안심문구 */
.form .description {}
.form .description p,
.form .description .ad_txt,
.form .description span {font-size: 80%; font-weight: normal;}

.form .submit {width: 90%; margin: 5% auto 0; display: flex; gap: 2%;}
.form .submit input[type="image"] {width: 49%;}

/* 개인정보처리방침 */
.form .agBox {font-size: 90%; margin: 1% auto;}
.form .agBox a {font-weight: normal;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 65%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (max-width: 640px){
}
@media screen and (max-width: 480px){
    .comments {top: 6%;}
    .comments .box {height: 33%;}
    .count-box {top: 22%;}
    .comments .box .list li {padding: 6px 0;}
    .count-box span {font-size: 1.3rem;}

    .q_select label span {font-size: 130%;}
    .db-box .db-inner .user-info .title {width: 25%;}
}

@media screen and (max-width: 395px){
    .comments {top: 7%;}
    .comments .box {height: 40%;}
}
@media screen and (max-width: 375px){
}
</style>
<div class="overlay"></div>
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
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="container">
            <div class="img-area">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png">
                <span class="count-box">
                    <span id="days"></span>
                    <span id="hours"></span>
                    <span id="mins"></span>
                    <span id="secs"></span>
                </span>
            </div>
        </div>
            <div class="formContents full-height">
                <section class="page" id="page-1">
                    <div class="img-box">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif"></div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
                    </div>

                    <!-- 신청현황 롤링 -->       
                    <div class="comments">	
                        <div class="box">		
                            <ol class="list">
                            </ol>
                        </div>
                    </div>
                    <div class="subscribe" data-limit="10" style="display: none;"></div>
                    <script>setInterval(function(){$('.comments li:first').slideUp(function(){$(this).show().parent().append(this)})},2000);</script>
                    
                    <div class="next-btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
                    
                </section>

                <section class="page" id="page-2">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png"></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.png"></div>
                    
                    <div class="next-btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
                </section>

                <section class="page" id="page-3">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="눈꺼풀 처짐"><span>눈꺼풀 처짐</span></label>
                        <label><input type="radio" name="tadd1" value="눈밑 지방"><span>눈밑 지방</span></label>
                        <label><input type="radio" name="tadd1" value="눈가 주름"><span>눈가 주름</span></label>
                        <label><input type="radio" name="tadd1" value="복합적 요인 & 기타"><span>복합적 요인 & 기타</span></label>
                    </div>
                    <div class="next-btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
                </section>

                <section class="page" id="page-4">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_08.png"></div>

                    <div class="db-box">
                        <div class="db-inner">
                            <div class="top">
                                <div class="user-info">
                                    <span class="title">이름</span>
                                    <input type="text" name="name" id="name" class="inp" required autocomplete="off">
                                </div>
                                <div class="user-info">
                                    <span class="title">나이</span>
                                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2">
                                </div>
                            </div>
                            <div class="bottom">
                                <div class="user-info">
                                    <span class="title">전화번호</span>
                                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11">
                                </div>
                            </div>
                        </div>
                        <div class="submit">
                            <input type="image" onclick="fnForm('form-1');" value="" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_03.png" />
                            <input type="image" onclick="fnForm('form-1');" value="" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_04.png" />
                        </div>
                        
                        <div class="agBox">
                            <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                        </div>
                        <div class="description">
                            <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                            <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                            <span>대상 : ${resVo.target}</span>
                        </div>
                    </div>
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
    <div class="container bottom">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.png"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
        getComment(`${eventSeq}`);
	});

    //푸터 flex
    function setRealHeight() {
        const realHeight = window.visualViewport?.height || window.innerHeight;
        const vh = realHeight * 0.01;
        document.documentElement.style.setProperty('--vh', vh + 'px');
    }

    window.addEventListener('DOMContentLoaded', setRealHeight);
    window.visualViewport?.addEventListener('resize', setRealHeight);
    window.addEventListener('resize', setRealHeight);

    function returnComment(resultData, meoreData){
		resultData.forEach(function(idx,obj) {
			var data = resultData;
			
			for(v in resultData) {
				var html  = '<li style="overflow: hidden; display: list-item;">' + data[v].name + " " + '신청완료' + data[v].regDate + '</li>';
				
				$('.comments .box .list').append(html);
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

        $("#days").html(day);
        $("#hours").html(hour);
        $("#mins").html(min);
        $("#secs").html(sec);
    }
    setInterval(remainedTime, 1000);

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
    });

    // 첫페이지 음성 재생
    document.getElementById("wrap").addEventListener("click", () => {
        var page_num = $('.page:visible').index() + 1;
        if(page_num == 1){
            setTimeout(function(){
                setTimeout(function(){ $('#location').trigger('play'); },500);
            },500); 
        }  
    }, {once: true});   

    // 입력된 이름 출력
    $('input[name="name"]').change(function(){
        let userName = $(this).val();
        $('.namePrintBox').eq(0).html(userName + '님 안녕하세요!');
        $('.namePrintBox').not(':first').html(userName + '님');
    });

    //add1 이미지 on/off 변경
    $('input[name="tadd1"]').bind('click', function() {
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // 다음페이지 이동
    function moveNextPage(page_num){
        var $section = $('#page-'+page_num).closest('section');
        setTimeout(function() {
            $section.hide();
            $section.next().show();
        }, 300);
    }

    // 페이지 경우의 수에 따른 클릭 이벤트
    $('.next-btn, button.agree, input[name="tadd1"]').on('click', function(){
        var page_num = $('.page:visible').index() + 1;
        if(page_num == 1){
            if($(this).parents('.page').find('input').val() !== ""){
                moveNextPage(page_num);
            }
            else{
                alert("이름을 입력해주세요");
                $(this).parents('.page').find('input').focus();
            }
        }
        else if(page_num == 2){
            moveNextPage(page_num);
        }
        else if(page_num == 3){
            if($(this).parents('.page').find('input').is(':checked') == true){
                moveNextPage(page_num);
            }
            else{
                alert("항목을 선택해주세요");
            }
        }
    });

    function fnForm(formId){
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
		
		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문'
			//,'add2': '설문'
			// ,'add3': '설문'
			// ,'add4': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>