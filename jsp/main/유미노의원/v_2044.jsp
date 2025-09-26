<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
.form-inner {padding-bottom: 5%;}

/* 슬라이드 영역 */
.swiper-slide img{width: 100%;}
/* 설문영역 */
.question_box {}
.question_box .question {width: 70%; margin: 5% auto;}
.q_select {width: 90%; margin: 0 auto;}
.q_select label {width: 100%; margin-bottom: 2%;}
.q_select label img {width: 100%;}

/* db영역 */
.form .formGroup {width: 90%; margin: 0 auto;}
.form .user_info {display: flex; align-items: center; gap: 2%; height: 4em; margin-bottom: 1%;}
.form .user_info .legend {display: block; width: 20%; text-align: center; color: #fff; background: #111111; font-size: 150%; height: 100%; display: flex ; align-items: center; justify-content: center; border-radius: 0.2em;}
.form .user_info input {background: #f7f7f7; border: 1px solid #ddd; font-size: 150%; padding-left: 0.7em; border-radius: 0.2em;}

/* 이벤트기간, 대상 */
.form .description .ad_txt {padding: 4% 0;}
.form .agBox {margin: 2% auto;}
.form .description p,
.form .description span {font-weight: normal; font-size: 80%; padding: 0;}

/* 실시간 신청 현황 */
.sign_wrap {padding: 3% 0; overflow: hidden; background: #00044c;}
.subscribe_title {font-size: 250%; font-weight: 700; color: #fff; text-align: center;  margin: 0 auto; padding: 0% 0 3%;}
.marquee-wrap .sign {padding: 1% 0; display: flex; width: max-content; gap: 1.5em; padding-bottom: 2em;}
.subscribe {background: none; display: flex; gap: 2%; padding: 0;animation: slide 30s linear infinite; flex-shrink: 0;}
.subscribe .content {border-radius: 1.5em; padding: 1.8em; border: 1px solid #fff; color: #fff; background: transparent; flex-shrink: 0;}
.subscribe .content:last-child {border: 1px solid #fff;}
.subscribe .content .msg {padding-bottom: 1em;}
/* submit */
.form .submit {display: flex; gap: 2%; width: 90%; margin: 0 auto;}
.form .submit input[type="image"] {width: 49%;}

/* 결과영역 */
#result {position: absolute; top: 50%; transform: translateY(-50%); left: 10%; font-size: 150%; font-weight: 700;}


/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}

@media screen and (max-width: 430px){
    .form .user_info {height: 3em;}
    .form .user_info .legend {font-size: 130%; width: 35%;}
    .form .user_info input {font-size: 130%;}
    #result {font-size: 120%;}
    .subscribe_title {font-size: 180%;}
}

@media screen and (max-width: 395px){
}

@media screen and (max-width: 375px){
}

</style>
<!-- inculde -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- inculde end -->
<div id="wrap"> 
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    <!-- swiper -->
    <div class="swiper mySwiper">
        <div class="swiper-wrapper">
            <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.jpg"></div>
            <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.jpg"></div>
            <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.jpg"></div>
        </div>
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
        
        <div class="form-inner">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
            <div class="question_box">
                <div class="question img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="유두 및 유륜만 볼록하게 튀어나옴"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                    <label><input type="radio" name="tadd1" value="가슴 일부가 돌출되어 있음"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                    <label><input type="radio" name="tadd1" value="돌출과 처짐이 동반되어 있음"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
                </div>
            </div>
            <div class="description">
                <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
            </div>

            <div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required  autocomplete="off" placeholder="이름을 입력해주세요">
                </div>
                <div class="user_info user_age">
                    <span class="legend">나이</span>
                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이를 입력해주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">전화번호</span>
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호 ('-'없이 입력)">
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

            <div class="submit">
                <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
                <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png">
            </div>

            <div class="result-box img-area">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.gif">
                <span id="result"></span>
                <script>$('input[name="name"]').keyup(function(){$("#result").text($('input[name="name"]').val());});</script>
            </div>
        
            <div class="description">
                <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <span>대상 : ${resVo.target}</span>
            </div>
        </div>

        <!-- 신청자 현황 -->
        <div class="sign_wrap">
            <div class="subscribe_title">현재까지 신청자</div>
            <div class="subscribe_group marquee__group subscribe"></div>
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
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>

</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`); // 댓글 관련 함수
	});

    function returnComment(resultData, meoreData){
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '	<div class="name">'+ data[v].name + '|' + data[v].phone + '</div>';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '</div>';
                $(obj).append(html);
            }
        });
    }

    // 슬라이드
    var swiper = new Swiper(".mySwiper", {
        // spaceBetween: 30,
        centeredSlides: true,
        autoplay: {
        delay: 2500,
        disableOnInteraction: false,
        },
        loop:true,
    });

    //설문 클릭시 이미지 on/off
    $('input[name*="tadd"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector('input[name="tadd1"]:checked');
		if (!selectedRadio1) {
			alert("설문을 선택해주세요.");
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
			, 'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>