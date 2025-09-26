<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
#wrap {font-family: 'noto serif'; background: #fff;} 
/* 고정버튼 */
.fixed {position: fixed; z-index: 9; bottom: 0%; cursor: pointer;}

/* 하단 form-inner */
.form_inner {background: #e0e0e0; padding: 3.75rem 3.375rem 3.9375rem;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {}
.formGroup .user_info {display: flex; align-items: center; margin-bottom: 1.2rem;}
.legend {padding-bottom: 0.8125rem; font-weight: 700;font-size: 1.5rem; width: 20%;}
/* .legend::after {display: inline-block; content: '*'; color: #22ab41; position: relative; top: -2px; left: 2px;} */
.formGroup .user_info input {padding: 1.625rem 0 1.6875rem 1.5rem; background-color: #fff; font-size: 1.25rem; width: 100%;}
.formGroup .user_info input::placeholder{color: #7c7c7c;}

.question_box {}
.question_box .question {font-size: 2rem; letter-spacing: -1px;}
.question_box .check_question {font-size: 1.7rem; margin-top: 2.8125rem;}
.question_box .question em {font-style: normal; font-weight: 700;}
.question_box .q_select {display: flex; justify-content: space-between; padding-left: 5%; margin: 3% 0;}
.question_box .check_question + .q_select {justify-content: center;}
.question_box .q_select label {width: 20%; font-size: 1.7rem;}
.question_box .q_select label img {width: 100%;}


/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {}

/* 타이머 */
.img-container {position: relative;}
.timer_box {position: absolute; top: 12%; left: 50%; transform: translateX(-50%); width: 100%; padding: 0 2.375rem; box-sizing: border-box;}
.timer_box span {position: absolute; top: 18%; color: #fff; font-size: 5rem; font-weight: 700;}
#day {left: 20.2%;}
#hour {left: 36.5%;}
#minute {left: 52.5%;}
#second {left: 68.2%;}

/* 슬라이드 */
.swiper-wrapper {padding-bottom: 5.4375rem;}
.swiper-slide img {width: 100%;}

/* 질문 박스 영역 */
.qna_box {padding: 1.8125rem 1.9375rem; background: #f1f1f1;}
.qna_box .qna_inner {background: #fff; padding: 1.375rem; border-radius: 1rem; border: solid 1px #e5e5e5;}
.qna_box .qna_content {}
.qna_box .qna_content .question {}
.qna_box .qna_content .question img {width: 100%;}
.qna_box .qna_content .answer {display: none;}
.qna_box .qna_content .answer img {width: 100%;}

/* submit */
.form .submit {width: 95%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

/* 실시간 신청 현황 */
.subscribe_container {background: #fff; padding: 1.5625rem 1.5625rem 1.625rem;}
.subscribe_bg {background-color:#e8e8e8; padding: 2.125rem 1.375rem 4.5rem; border-radius: 1.875rem;}
.subscribe_container .title {font-size: 2.2rem; text-align: center; color: #1616bc; font-weight: 500; margin-bottom: 1.6875rem;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}
.subscribe {height: 250px; overflow: hidden; padding: 1.875rem 2.5rem; background: #fff; border-radius: 1.25rem; }
.subscribe .content {display: flex; justify-content: space-between; padding: 0; padding-bottom: 0.75rem; border-bottom: 1px solid rgba(28, 28, 28, 0.1)}
.subscribe .content:not(:last-child) {margin-bottom: 2%;}
.subscribe .content > div {margin-right: 8%; font-size: 1rem; padding: 0;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content .statusText1 {text-align: center; width: 6.75rem; border-radius: 2rem; padding: 0.375rem 0;}
.subscribe .content .statusText2 {text-align: center; width: 6.75rem; border-radius: 2rem; padding: 0.375rem 0;}
.subscribe .content .statusText1:not(.sky-bg) {background: #dccbff;}
.subscribe .content .statusText2:not(.yellow-bg) {color: #fff;background: #457eff;}
.sky-bg { background: #b4fcff;}
.yellow-bg { background: #fdff52;}

/* radio css */
.form input[type="checkbox"] + span,
.form input[type="radio"] + span {padding-left: 1.2em;}
.form input[type="checkbox"] + span:before,
.form input[type="radio"] + span:before {width: 0.8em; height: 0.8em; border: 0.07em solid #000; border-radius: 0 !important;}
.form input[type="checkbox"] + span:after,
.form input[type="radio"] + span:after {width: 1em; height: 0.5em; border-width: 0 0 0.2em 0.2em; border-color: #000 ;}
/* .form input[type="checkbox"] + span:before {border: 1px solid #000;} */

/* result box */
.result_box {display: flex; flex-flow: column; margin: 5% 0;}
.result_box .img-area:nth-child(1) {width: 50%; margin: 0 auto 5%;}
#result {position: absolute; top: 50%; transform: translateY(-50%); left: 7%; display: block; font-size: 1.5rem;}


@media screen and (max-width: 430px){
    .subscribe {height: 100px; }
    .subscribe .content > div {font-size: 1.4rem;}
    .formGroup .user_info input,
    .question_box .select_box .q_select {font-size: 2rem;}
    .timer_box span {top: 22%;}
    .subscribe .content .statusText1,
    .subscribe .content .statusText2 {padding: 0.375rem 0.5rem;}
}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- include -->
<div id="wrap"> 
    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="img-area timer_box">
            <span id="day"></span>
            <span id="hour"></span>
            <span id="minute"></span>
            <span id="second"></span>
        </div>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif"></div>
    
    <div class="form">
        <form id="form-1" method="POST" action="./<?=$this->no?>/proc" accept-charset="utf-8"> 

        <div class="form_inner">
            <div class="question_box">
                <div class="question">Q. 희망하는 통신사를 선택해주세요</div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="SKT"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                    <label><input type="radio" name="tadd1" value="LG"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                    <label><input type="radio" name="tadd1" value="KT"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                    <label><input type="radio" name="tadd1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
                </div>
            </div>
			<div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required value="" autocomplete="off" placeholder="이름을 입력해주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" value="" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
                </div>
			</div>

            <div class="question_box">
                <div class="question check_question">
                    확인사항 : <em>재약정, 통신미납, 약정미종료</em> 모두 해당되지 않습니다
                </div>
                <div class="q_select">
                    <label><input type="radio" name="tadd2" value="네"><span>네</span></label>
                    <label class="close_btn"><input type="radio" name="add2" value="아니요"><span>아니요</span></label>
                </div>
            </div>

            <div class="agBox">
                <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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
                <p>이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target">대상 : </span>
            </div>
        </div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
		<input type="hidden" id="branch" 		name="branch" value="${resVo.branch}"/>
		<input type="hidden" id="eventSeq" 		name="eventSeq" value="${resVo.eventSeq}"/>
		<input type="hidden" id="site" 			name="site" value="${site}"/>
		<input type="hidden" id="media" 		name="site" value="${media}"/>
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
    </form>
	</div>

    <div class="subscribe_container">
        <div class="subscribe_bg">
            <div class="title">실시간 신청현황</div>
            <div class="subscribe" data-limit="10"></div>
        </div>
    </div>

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>

        <div class="form">
        <form id="form-2" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
            <div class="question_box">
                <div class="question">Q. 희망하는 통신사를 선택해주세요</div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="SKT"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                    <label><input type="radio" name="tadd1" value="LG"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                    <label><input type="radio" name="tadd1" value="KT"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                    <label><input type="radio" name="tadd1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
                </div>
            </div>
			<div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required value="" autocomplete="off" placeholder="이름을 입력해주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" value="" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
                </div>
			</div>

             <div class="question_box">
                <div class="question check_question">
                    확인사항 : <em>재약정, 통신미납, 약정미종료</em> 모두 해당되지 않습니다
                </div>
                <div class="q_select">
                    <label><input type="radio" name="tadd2" value="네"><span>네</span></label>
                    <label class="close_btn"><input type="radio" name="add2" value="아니요"><span>아니요</span></label>
                </div>
            </div>

            <div class="agBox">
                <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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


            <div class="submit"><input type="image" onclick="fnForm(this, event);" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
        
            <div class="description">
                <p>이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target">대상 : </span>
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
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function(){
	    initDate();/* 기간항목 start */
	    
	    blockSourceView();//드래그, 우클릭 방지
	});

    //rem단위 퍼센트 변환
    function setFontSize(){
		const wrap = document.getElementById('wrap');
		const wrapWidth = wrap.offsetWidth;
	
		// #wrap의 width를 기준으로 font-size 설정
		document.documentElement.style.fontSize = (wrapWidth / 818) * 16 + 'px';
	}
	window.addEventListener('resize', setFontSize);
	setFontSize();

    //설문 클릭시 이미지 on/off
    $('input[name*="tadd"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });


    // 슬라이드
    var swiper = new Swiper(".mySwiper", {
        spaceBetween: 10,
        centeredSlides: true,
        autoplay: {
            delay: 2500,
            disableOnInteraction: false,
        },
        loop :true,
        });

    //질문 클릭 이벤트
    $(document).ready(function() {
        $('.question').on('click', function() {
            // 현재 클릭한 question의 부모(qna_content) 안에서 answer 찾아서 토글
            $(this).siblings('.answer').stop(true, true).slideToggle(300);
        });
    });

    let today = new Date()
    let Year = today.getFullYear()

    // Comment Start
    function getComment() {
        $('.subscribe').each(function(idx,obj) {
            var ID = $('.content', obj).last().data('id');
            var limit = $(obj).data('limit');
            if(typeof ID == 'undefined') ID = '';
            if(!limit) limit = 20;
            $.ajax({
                type: "POST",
                url: "./<?php echo $this->no;?>/ajaxproc",
                data: "mode=getComment&limit="+limit+"&lastmsg="+ ID, 
                dataType: 'json',
                cache: false,
                success: function(result){
                    if(result.result) {
                        $('.btn_moreSubscribe', obj).remove();
                        var data = result.data;
                        for(v in data) {
                            var statusText1 = Math.random() < 0.5 ? '설치 완료' : '접수 진행';
                            var statusText2 = Math.random() < 0.5 ? '입금 대기' : '입금 완료';
                            var backgroundClass1 = statusText1 === '설치 완료' ? 'sky-bg' : '';
                            var backgroundClass2= statusText2 === '입금 대기' ? 'yellow-bg' : '';
                            var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                            html += '	<div class="name">'+ data[v].name +'</div>';
                            html += '	<div class="statusText1 ' + backgroundClass1 + '">' + statusText1 + '</div>'; // 랜덤 텍스트 및 클래스 적용
                            // html += '   <div class="statusText2 ' + backgroundClass2 + '">' + statusText2 + '</div>'; // 랜덤 텍스트 및 클래스 적용
                                html += '	<div class="date">'+ Year + '-' + data[v].reg_date +'</div>';
                                // html += '	<div class="phone">' + data[v].phone +'</div>'
                                html += '</div>';
                            $(obj).append(html);
                        }
                    }
                }
            });
        });
        return false;
    }

    getComment();
    $('.subscribe').on("click", ".btn_moreSubscribe", function(e) {
        $('.btn_moreSubscribe').prop('disabled', true);
        e.preventDefault();
        getComment();
    });

	setInterval(function(){
        $('.subscribe .content:first').slideUp(function(){
            $(this).show().parent().append(this)
        })
    },2000);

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

        $("#day").html(day);
        $("#hour").html(hour);
        $("#minute").html(min);
        $("#second").html(sec);
    }
    setInterval(remainedTime, 1000);

    // db-btn 클릭시 db단 이동
    $('.db_btn').on('click',function(){
        const formOffset = $('.form_inner').offset().top;

        $('html, body').animate({
            scrollTop: formOffset
        }, 500); // 500ms 동안 스크롤 이동
    });

    // 확인사항 아니요 클릭시
    $('.close_btn').on('change',function(){
        alert('재약정, 통신미납, 약정미종료 해당 시 신청 불가능합니다.');
        $('.close_btn input').prop('checked', false);
    });

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		
		/* form id로 proc */
		let procForm = document.getElementById(formId);

		let selectedRadio1 = procForm.querySelector('input[name="tadd1"]:checked');
		if (!selectedRadio1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}
		
		let selectedRadio2 = procForm.querySelector('input[name="tadd2"]:checked');
		if (!selectedRadio2) {
			alert("설문2 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		}

		// 필수값 체크 항목
		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>