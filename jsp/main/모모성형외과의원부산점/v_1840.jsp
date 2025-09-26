<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
#wrap {overflow: hidden;}
.form {padding: 5% 0;}
.page:not(.page[data-value="1"]) {display: none;}
.gage {width: 80%; margin: 5% auto;}
.question {width: 60%; margin: 0 auto 5%;}

/* 슬라이드 */
.swiper {width: 90%; margin: 5% auto;}
.swiper-slide img {width: 100%;}

/* 설문영역 */
.q_select {display: flex ; flex-flow: column; align-items: center;}
.q_select label {width: 70%; margin-bottom: 2%;}
.q_select label img {width: 100%;}

/* db영역 */
.input_box {display: flex; gap: 2%; flex-flow: row wrap; width: 80%; margin: 5% auto;}
.input_box .user_info {width: 49%;}
.input_box .user_info:not(:nth-of-type(3)){margin-bottom: 2%;}
.input_box .user_info:nth-of-type(3) {width: 100%;}
.input_box .user_info input {background: #f4f4f4; border: 2px solid #878787; padding: 0.8em; font-size: 150%; text-align: center; border-radius: 0.5em;}

/* 첫번째 페이지 */
.desc_01 {width: 90%; margin: 0 auto;}
.desc_02 {width: 85%; margin: 0 auto 5%;}
.desc_03 {width: 75%; margin: 0 auto; padding-bottom: 5%;}
.desc_04 {width: 70%; margin: 0 auto 5%;}
.next-btn {width: 70%; margin: 0 auto; }
.form .agBox {margin: 0 auto; padding: 2% 0;}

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


@media screen and (max-width: 768px) {
    body {font-size: 1.3vw;}
}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- include -->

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

            <section class="page" data-value="1">
                <div class="img-area desc_01"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
                <div class="swiper mySwiper">
                    <div class="swiper-wrapper">
                        <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                        <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                        <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
                        <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_04.png"></div>
                        <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_05.png"></div>
                        <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_06.png"></div>
                    </div>
                </div>
                <div class="img-area desc_02"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
                <div class="img-area desc_03"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
                <div class="next-btn img-area" onclick="goToNextPage(1)"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
                <div class="agBox">
                    혜택 안내를 위한<a href="#" class="btn-agreement">개인정보 수집 및 이용</a>에 동의해주세요
                </div>
                <input type="hidden" id="agBox" 			name="agBox" value="Y"/>
            </section>

            <section class="page" data-value="2">
                <div class="img-area desc_03"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
                <div class="img-area desc_01"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
                <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_01.png"></div>
                <div class="question_box">
                    <div class="img-area question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" onchange="goToNextPage(2);" value="이마"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                        <label><input type="radio" name="tadd1" onchange="goToNextPage(2);" value="정수리"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                        <label><input type="radio" name="tadd1" onchange="goToNextPage(2);" value="여러 부위"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
                        <label><input type="radio" name="tadd1" onchange="goToNextPage(2);" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_04.png"></label>
                    </div>
                </div>
            </section>

            <section class="page" data-value="3">
                <div class="img-area desc_03"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
                <div class="img-area desc_01"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
                <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_02.png"></div>
                <div class="img-area desc_04"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.png"></div>
                <div class="img-area question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.png"></div>
                <div class="description">
                    <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를<br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 :  ${resVo.target}</span>
                </div>

                <div class="input_box">
                    <div class="user_info">
                        <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" maxlength="7" placeholder="이름">
                    </div>
                    <div class="user_info">
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                    </div>
                    <div class="user_info">
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호 ('-' 없이 입력)">
                    </div>
                </div>

                <div class="submit"><input type="image" onclick="fnForm('form-1')" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
                <div class="subscribe"></div>
            </section>
            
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
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.png"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>    
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
        getComment('1840'); // 댓글 관련 함수
    });

    // 댓글 더보기
    function returnComment(resultData, meoreData){
        var today = new Date();   
            var month = today.getMonth() + 1;
            var dateNum;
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
            if(meoreData > 10) {
                $(obj).append('<button type="button" class="btn_moreSubscribe">댓글 더보기 &raquo;</button>');	
            }
        });
    }

    // 슬라이드
    var swiper = new Swiper(".mySwiper", {
        slidesPerView: 1,
        centeredSlides: true,
        autoplay: {
            delay: 2500,
        },
        loop :true,
    });

    //설문 on/off
    $('input[name*=tadd]').bind('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // 다음 페이지로 이동
	function goToNextPage(pageNum) {
        $('[data-value="' + pageNum + '"]').delay(300).hide('slide', {'direction':'left'}, 300, function() {
			$('[data-value="' + (pageNum + 1) + '"]').effect('slide', {'direction':'right'});
		});
	}

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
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
			,'add1': '설문'
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};

		validateForm(procForm, required);
	}
</script>