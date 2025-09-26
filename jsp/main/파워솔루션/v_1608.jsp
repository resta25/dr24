<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
#wrap {font-family: "Pretendard-Regular", sans-serif; background: #fff; overflow: hidden;}
.count_box {position: absolute; top: 2.95%; left: 55.2%; transform: translateX(-50%); padding: 2.3% 2.5%; font-size: 187%; text-align: center; color: #000; font-weight: 700; line-height: 1; box-sizing: border-box;}
/* db영역 */
.form .db-box {background: #fff; padding: 5% 10%;}
.form .input_row {display: flex; align-items: center; background: #fff; margin-bottom: 2%;}
.form .input_row .title {width: 20%; font-size: 156.5%; font-weight: 500; letter-spacing: -1.38px; color: #272727;}
.form .input_row:last-child .title {align-self: flex-start; padding-top: 2.5%;}
.form .input_row textarea,
.form .input_row input {font-size: 1.2rem; border: 1px solid #f00; padding: 2.7% 3.4%; border-radius: 0.625rem;}
.form .input_row input::placeholder {font-size: 1.2rem; color: #797979;}

.form .agBox { margin: 2% auto;}
.form .submit input[type="image"] {width: 100%;}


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

/* 실시간 신청 현황 */
.subscribe_container {height: 25.125rem; background: url('//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg') no-repeat center center / 100%; margin: 3.5% auto; padding: 0 3.1%;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}

.subscribe {overflow: hidden; height: 16.875rem; background-color: transparent; padding: 14% 5.5% 0;}
.subscribe .content {padding: 0; padding-bottom: 1.5%; display: flex; align-items: center; font-size: 100%; margin: 1.5% 1%; justify-content: space-between; border-bottom: 1px solid #f3f3f3;}
.subscribe .content > div {width: calc(100% / 4);}
.subscribe .content .date {text-align: right;}
/* .subscribe .content .name {margin-right: 3%; display: flex; align-items: center; width: 15%;} */
/* .subscribe .content .text.color-bg {width: 15%;} */
/* .subscribe .content .name::after 
    display: inline-block;
    width: 2px;
    height: 30px;
    content: '';
    background-color: #24854e;
    margin-left: 20px;
} */
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content:last-child {font-size: 100%;}
.subscribe .content .text { text-align: center; width: 15%;}
.color-bg {
        background-color: #ffee82;
        font-weight: 700;
        border-radius: 1em;
    }


@media screen and (max-width: 768px){
    .count_box {font-size: 175%;}
    .form .input_row textarea, .form .input_row input {font-size: 1rem;}
    .form .input_row input::placeholder {font-size: 1rem;}
    .form .input_row .title {font-size: 130%;}
    
    .subscribe_container {height: 23.125rem;}
    .subscribe { height: 14.875rem; padding: 16% 5.5% 0;}
}
@media screen and (max-width: 700px){
    .count_box {font-size: 140%;}

    .subscribe_container {height: 18.125rem;}
    .subscribe { height: 9.875rem;
        padding: 17% 5.5% 0;}
}
@media screen and (max-width: 590px){
    .form .input_row .title {font-size: 120%;}
}
@media screen and (max-width: 500px){
    .count_box {font-size: 120%;}
    .form .input_row .title {font-size: 105%;}
    .form .input_row input::placeholder {font-size: 0.875rem;}
    /* .subscribe {height: 200px;} */
    .subscribe .content, .subscribe .content:last-child{font-size: 80%;}
    .formGroup .user_info input, .question_box .q_select {font-size: 120%;}
    .top-text {font-size:100%;}

    .subscribe_container {height: 17.125rem; margin: 3.5% auto;padding: 0 3.1%;}
    .subscribe { height: 8.875rem;padding: 20% 5.5% 3%;}
}

@media screen and (max-width: 430px) {
    .count_box {font-size: 100%;}
    .form .input_row {border-radius: 0.5rem;}
    .form .input_row .title {width: 30%;}
    .form .input_row .title, 
    .form .input_row input {font-size: 1rem;}

    .subscribe_container {
        height: 13.125rem;
        margin: 3.5% auto;
        padding: 0 3.1%;
    }
    .subscribe {height: 6.875rem; padding: 18% 5.5% 3%;}
}

@media screen and (max-width: 395px) {
}

</style>
<!-- swiper -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- swiper -->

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
    <div class="container">
        <div class="img-area">
            <div class="count_box"><span class="count"></span></div>
            <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.gif">
        </div>
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

            <div class="db-box">
                <div class="formGroup">
                    <div class="input_box">
                        <div class="input_row">
                            <div class="title">*이름</div>
                            <input type="text" name="name" id="name" value="" class="inp" required="" autocomplete="off" placeholder="이름을 입력하세요">
                        </div>
                        <div class="input_row">
                            <div class="title">*나이</div>
                            <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이를 입력하세요">
                        </div>
                        <div class="input_row">
                            <div class="title">*전화번호</div>
                            <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호를 (’-’ 없이) 입력하세요">
                        </div>
                        <div class="input_row">
                            <div class="title">문의사항</div>
                            <textarea name="add1" id="add1" class="inp" rows="5" autocomplete="off"></textarea>
                        </div>
                    </div>
                </div>
                <div class="agBox">
                    <label><input name="agBox" type="checkbox" checked><span>개인 정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="https://seye.kr/privacy.html" class="btn-agreement" target="_blank" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;" >[자세히 보기]</a>
                </div>
                <div class="submit">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png">
                </div>

                <div class="description">
                    <p id="event-period"></p>
                    <div class="ad_txt">안심하세요! 본페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span class="target">대상 : ${resVo.target}</span>
                </div>
            </div>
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

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>

    <div class="subscribe_container">
        <div class="subscribe" data-limit="10"></div>
    </div>

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    <div class="container">
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div> -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script> 
    $(document).ready(function(){
        initDate();/* 기간항목 start */
        
         getComment('1608');
        $('.subscribe').on("click", ".btn_moreSubscribe", function(e) {
            $('.btn_moreSubscribe').prop('disabled', true);
            e.preventDefault();
            getComment('1608');
        });
        
        blockSourceView();//드래그, 우클릭 방지
    });
    
    // count
    $(document).ready(function() {
        let count = 45; // 초기 인원 수
        const intervalTime = 3000; // 3초마다 업데이트

        // 인원 수 업데이트 함수
        function updateCount() {
            let countText = count + '명'
            $('.count').text(countText); // 인원 수를 화면에 표시

            count--; // 인원 수 감소
            if (count < 0) {
                count = 45; // 0이 되면 다시 45로 초기화
            }
        }

        // 3초마다 updateCount 함수 실행
        setInterval(updateCount, intervalTime);

        // 페이지 로드 시 초기 인원 표시
        updateCount();
    });

   function returnComment(resultData, meoreData){
		var today = new Date();   
			var month = today.getMonth() + 1;
			var dateNum;
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in data) {
                var statusText = '신청완료'
                var backgroundClass = statusText === '신청완료' ? 'color-bg' : '';
                var html  = '<div class="content" data-id="'+ data[v].eid +'">';
                    html += '	<div class="name">'+ data[v].name + '</div>';
                    html += '	<div class="phone">'+ data[v].phone +'</div>';
                    html += '   <div class="text ' + backgroundClass + '">' + statusText + '</div>'; 
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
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

// Comment End

function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		
		/* form id로 proc */
		let procForm = document.getElementById(formId);

		
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			,'age': '나이'
			,'phone': '전화번호'
			//,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>