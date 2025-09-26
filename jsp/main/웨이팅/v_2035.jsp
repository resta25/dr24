<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

.form-inner {background: #4c240d; padding: 6% 7%;}


/* 설문영역 */
.question_box {background: #fff; padding: 5%; border-radius: 1em;}
.question {font-size: 230%; letter-spacing: -1px; display: flex; gap: 2%; line-height: 1.2; padding-bottom: 3%;}
.question span {display: block;}
.question .num {font-weight: 700; color: #ed2d13;}
.question .q_txt b {position: relative; z-index: 1;}
.question .q_txt b::after {position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); content: ''; display: inline-block; width: 100%; height: 20px; background: #fffb92; z-index: -1;}
.q_select {width: 100%; display: flex; justify-content: space-between; gap: 2%;}
.q_select label {background: #fff; border: 2px solid #000; padding: 0.8em; border-radius: 0.8em; width: calc(100% / 4 - 2%);}
.q_select label.active {border:  2px solid #ed2d13;}
label .sel-box {display: flex; flex-direction: column; gap: 3%;}
label .sel-box .sel-btn {display: block; width: 1.5em; height: 1.5em; border-radius: 50%; border: 1px solid #000; position: relative;}
label .sel-box .sel-btn.active {border: 1px solid #ed2d13;}
label .sel-box .sel-btn.active::after {display: inline-block; content: ''; width: 1em; height: 1em; background: #ed2d13; border-radius: 50%; position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%);}
label .sel-box .sel-text {display: block; font-size: 240%; font-weight: 700; padding-left: 0.7em;}

/* db영역 */
.text-img {width: 100%; margin: 2em auto 0;}
.formGroup {}
.formGroup .user_info {display: flex; align-items: center; background: #fff; border-radius: 1em; padding: 1.2em 0 1.2em 1.2em; margin-bottom: 2%;}
.formGroup .user_info .legend {font-size: 150%; width: 25%; font-weight: 700;}
.formGroup .user_info .legend::after {content: '*'; display: inline-block; color: #ed2d13; font-weight: 700; position: relative; left: 5%;}
.formGroup .user_info input{font-size: 150%;}

/* 이벤트기간, 대상 */
.form .description {display: flex; justify-content: center; gap: 5%; padding: 3% 0;}
.form .description p,
.form .description span {color: #fff; font-weight: normal; font-size: 80%; padding: 0; margin: 0;}
.form .description .ad_txt {color: #b4aaa6; padding: 3% 0;}
.form .agBox {color: #fff;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}

/* 실시간 신청현황 */
.subscribe-box {background: #2a2053; padding: 3%;}
.subscribe-box .sub-title {display: flex; align-items: center; gap: 5%; justify-content: center; padding-bottom: 3%; }
.subscribe-box .sub-title img {width: 3%;}
.subscribe-box .sub-title .sub-txt {font-size: 230%; color: #fff; text-align: center; font-weight: 700;}
.subscribe {height: 150px; padding: 2%;}
.subscribe .content {padding: 0; display: flex;  border-bottom: 1px solid #ccc; margin: 1% 0; justify-content: space-between; font-size: 100%;}
.subscribe .content > div {padding: 0;}
/* .subscribe .content .phone,
.subscribe .content .msg {width: 15%;} */
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content .text {border: 1px solid #000; text-align: center; width: 10%; margin-bottom: 1%;}
.yellow-bg { background-color: yellow; }

/* submit */
.form input[type=submit] {background: #ed2d13; color: #fff; font-weight: 700; font-size: 280%; padding: 3%; text-align: center; width: 80%; margin: 3% auto 0; border-radius: 5em; border: none; cursor: pointer;}

@media screen and (max-width: 430px){
    .question {font-size: 200%;}
    label .sel-box .sel-text {font-size: 140%; padding-left: 0.3em;}
    label .sel-box .sel-btn {
        width: 1.2em;
        height: 1.2em;
    }
    label .sel-box .sel-btn.active::after {
        width: 0.6em;
        height: 0.6em;
    }
    .formGroup .user_info {padding: 1em 0 1em 1em;}
    .formGroup .user_info .legend,
    .formGroup .user_info input {font-size: 130%;}
    .form input[type=submit] {font-size: 180%;}
    .form .description {flex-direction: column;}

    .subscribe-box .sub-title .sub-txt {font-size: 150%;}
    .subscribe {height: 100px;}
    .subscribe .content {font-size: 75%;}
    .subscribe .content .text {padding: 0 1%; width: 15%;}
}

@media screen and (max-width: 395px){
    .question {font-size: 170%;}
}

@media screen and (max-width: 375px){
}

</style>

<div id="wrap"> 
    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
        
        <div class="form-inner">
            <div class="question_box">
                <div class="question">
                    <span class="num">Q.</span>
                    <span class="q_txt"><b>희망하시는 통신사</b>를<br>선택해주세요</span>
                </div>
                <div class="q_select">
                    <label>
                        <input type="radio" name="tadd1" value="SKT">
                        <div class="sel-box">
                            <span class="sel-btn"><span class="sel-active"></span></span>
                            <span class="sel-text">SKT</span>
                        </div>
                    </label>
                    <label>
                        <input type="radio" name="tadd1" value="LG">
                        <div class="sel-box">
                            <span class="sel-btn"><span class="sel-active"></span></span>
                            <span class="sel-text">LG</span>
                        </div>
                    </label>
                    <label>
                        <input type="radio" name="tadd1" value="KT">
                        <div class="sel-box">
                            <span class="sel-btn"><span class="sel-active"></span></span>
                            <span class="sel-text">KT</span>
                        </div>
                    </label>
                    <label>
                        <input type="radio" name="tadd1" value="기타">
                        <div class="sel-box">
                            <span class="sel-btn"><span class="sel-active"></span></span>
                            <span class="sel-text">기타</span>
                        </div>
                    </label>
                </div>
            </div>

            <div class="img-area text-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>

            <div class="description">
                <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
            </div>

            <div class="formGroup">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required  autocomplete="off" placeholder="이름을 입력해주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처 ('-'없이 입력)">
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

            <div class="submit"><input type="submit" onclick="fnForm('form-1');" value="지원금 알아보기"></div>
        
            <div class="description">
                <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                <span>대상 : ${resVo.target}</span>
            </div>
        </div>

        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>

        <div class="subscribe-box">
            <div class="sub-title">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/arrow_icon.png">
                <span class="sub-txt">실시간 신청 현황</span>
                <img src="//static.resta.co.kr/event/v_${eventSeq}/arrow_icon.png">
            </div>
            <div class="subscribe" data-limit="10"></div>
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
                var statusText = Math.random() < 0.5 ? '접수중' : '접수완료'; // 랜덤으로 '접수중' 또는 '접수완료' 선택
                var backgroundClass = statusText === '접수완료' ? 'yellow-bg' : ''; // '접수완료'일 경우에만 클래스 추가
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '	<div class="name">'+ data[v].name + '</div>';
                    html += '	<div class="phone">' + data[v].phone +'</div>'
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '    <div class="text ' + backgroundClass + '">' + statusText + '</div>'; // 랜덤 텍스트 및 클래스 적용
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

    // 설문클릭시 on/off (active 추가)
    $(function() {
        $('input[name*="tadd"]').on('change', function() {
            var $label = $(this).closest('label');

            // 모든 label과 sel-btn에서 active 제거
            $('input[name="tadd1"]').closest('label').removeClass('active')
                .find('.sel-btn').removeClass('active');

            // 선택한 항목에 active 추가
            $label.addClass('active');
            $label.find('.sel-btn').addClass('active');
        });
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
			// , 'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>