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

/* 하단 form-inner */
.form_inner {background: #e6e6e6; padding: 6% 7%;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {}
.formGroup .user_info {display: flex; flex-direction: column; margin-bottom: 3%;}
.legend {font-weight: 700; font-size: 150%; width: max-content; position: relative; margin-bottom: 3%;}
.legend::after {display: inline-block; content: '*'; color: #67b02b; position: absolute; top: 45%; transform: translateY(-50%); right: -1rem;}
.formGroup .user_info input {padding: 4%; font-size: 110%; border: 1px solid #757575; border-radius: 0.5rem; background: #fff;}
.form .submit input[type="image"] {width: 100%;}
.question_box {display: flex; flex-flow: column; }
.question_box .q_select {background: #353535; color: #fff; font-size: 150%; padding: 2%; padding-right: 0; border-radius: 0.5rem;}
/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #999;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {margin-top: 2%; width: 100%;}
.form .description p,
.form .description span,
.form .description .ad_txt {font-weight: normal; font-size: 80%; padding: 0;}

/* 실시간 신청 현황 */
.subscribe_container-bg {background: #fff; padding-bottom: 5%;}
.subscribe_container {background: #f1f1f1; width: 85%; margin: 0 auto; padding: 3%; border-radius: 0.8em;}
.subscribe_container .txt {font-size: 200%; font-weight: 700; text-align: center; padding: 2%; padding-top: 0;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}
.subscribe {height: 250px; overflow: hidden; padding: 2% 5%; background: #fff; border-radius: 0.8em; font-family: 'noto sans kr';}
.subscribe_bg {background-color:#1c1c34 ;}
.subscribe .content {padding: 0; display: flex; align-items: center; font-size: 100%; margin: 1% 0; justify-content: space-between; border-bottom: 1px solid #f3f3f3;}
.subscribe .content > div {width: calc(100% / 4);}
.subscribe .content .date {text-align: right;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content:last-child {font-size: 100%;}
.subscribe .content .text { text-align: center; width: 17%;}
.color-bg { background-color: #67b02b; color: #fff; font-weight: 700; border-radius: 2rem; }

.grid2 {display: flex; gap: 1rem; padding-top: 1rem;}
.nice-select {height: 70px; line-height: 70px; border: 1px solid #757575;}
.nice-select.wide .list {max-height: 28rem; overflow-y: auto;}

@media screen and (max-width: 500px){
    /* #wrap {padding-bottom: 0;} */
    .form_inner {padding: 5%;}
    #timer {font-size: 100%; top: 50%; right: 30%;}
    .subscribe {height: 200px;}
    .subscribe .content, .subscribe .content:last-child{font-size: 80%;}
    .formGroup .user_info input, .question_box .q_select {font-size: 120%;}
    .subscribe_container .txt {font-size: 150%;}
    .legend {font-size: 120%;}
    .day_container {font-size: 130%;}
    .subscribe .content .name {width: 10%;}
    .subscribe .content .date {width: 30%;}
    .nice-select {height: 50px; line-height: 50px;}
    .nice-select.wide .list {max-height: 10rem; overflow-y: auto;}
}

</style>
<!-- //INCLUDES -->
<script src="/js/sojaeji.js"></script>
<!-- INCLUDES// -->
<div id="wrap"> 
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
    </div>

    <div class="subscribe_container-bg">
        <div class="subscribe_container">
            <div class="txt">실시간 신청현황</div>
            <div class="subscribe" data-limit="10"></div>
        </div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="form_inner">
			<div class="formGroup formContents">
                <div class="user_info user_name">
                    <span class="legend">이름</span>
                    <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="성함을 입력해 주세요" >
                </div>
                <div class="user_info user_age">
                    <span class="legend">나이</span>
                    <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이를 입력해 주세요">
                </div>
                <div class="user_info user_phone">
                    <span class="legend">연락처</span>
                    <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해 주세요">
                </div>

                <!-- <select name="tadd1" class="package" required="">
                    <option value="" disabled="" selected="" hidden="" >패키지 선택</option>
                    <option value="A패키지">A패키지 - 가족사진 &amp; 리마인드 웨딩 무료촬영</option>
                    <option value="B패키지">B패키지 - 리마인드 웨딩 무료촬영</option>
                    <option value="C패키지">C패키지 - 가족사진 무료촬영 </option>
                    <option value="D패키지">D패키지 - 환갑, 칠순, 팔순 기념 특별 가족사진 무료촬영</option>
                    <option value="E패키지">E패키지 - 반려견(애완견) 가족사진 무료촬영</option>
                </select> -->
                <input type="radio" class="package" name="tadd1" value="-" checked>

                <div class="form_row">
                    <span class="legend">지역 선택</span>
                    <div class="grid2">
                        <select name="sido2" id="sido2" required=""></select>
                        <select name="gugun2" id="gugun2" required=""></select>
                        <!-- <span class="line"></span> -->
                        <input type="hidden" name="tadd2" id="dong2" value="00000">
                    </div>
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

            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
        
            <div class="description">
                <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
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

    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div>
    </div>

    <div class="img-area fixed db_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`); // 댓글 관련 함수
	});

    let today = new Date()
    let Year = today.getFullYear()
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
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="name">'+ data[v].name + '</div>';
                    html += '	<div class="phone">'+ data[v].phone +'</div>';
                    html += '   <div class="text ' + backgroundClass + '">' + statusText + '</div>'; 
                    html += '	<div class="date">'+ Year + '-' + data[v].regDate +'</div>';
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

    // db-btn 클릭시 db단 이동
    $('.db_btn').on('click',function(){
        const formOffset = $('.form_inner').offset().top;

        $('html, body').animate({
            scrollTop: formOffset
        }, 500); // 500ms 동안 스크롤 이동
    })

    $(function() {
        //주소 
        new sojaeji('sido2', 'gugun2', 'dong2');
    });

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창

        const selectedRadio1 = procForm.querySelector(`input[name="name"]`).value;
        if (!selectedRadio1) {
            if (event) event.preventDefault();
            alert("이름을 입력해 주세요.");
            $('input[name="name"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='name']").value = selectedRadio1;
        }

        const selectedRadio2 = procForm.querySelector(`input[name="age"]`).value;
        if (!selectedRadio2) {
            if (event) event.preventDefault();
            alert("나이를 입력해 주세요.");
            $('input[name="age"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='age']").value = selectedRadio2;
        }

        const selectedRadio3 = procForm.querySelector(`input[name="phone"]`).value;
        if (!selectedRadio3) {
            if (event) event.preventDefault();
            alert("연락처를 입력해 주세요.");
            $('input[name="phone"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='phone']").value = selectedRadio3;
        }

		let selectedRadio4 = procForm.querySelector('input[name="tadd1"]:checked');
		if (!selectedRadio4) {
		    alert("패키지를 선택해주세요.");
		    return;
		} else {
		    procForm.querySelector("input[name='add1']").value = selectedRadio4.value;
		}

        if($('input[name="tadd2"]').val()=="00000"){
            alert("지역을 선택해주세요!");
            return false;
        }else {
            procForm.querySelector("input[name='add2']").value = $('input[name="tadd2"]').val();
        }
        
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			, 'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>