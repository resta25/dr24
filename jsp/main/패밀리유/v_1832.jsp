<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
* {box-sizing: border-box;}
*::-webkit-scrollbar {display: none;}

body {font-family: 'Pretendard', sans-serif; font-size: 16px;}
.container {overflow: hidden;}
.img-area img {display: block;}
:root {
    --common-font-size: 1em;
    --common-box-padidng: 0.5em 1em;
    --common-border-radius: 1em;

    --remaining-font-size: 1.8em; /* 신청현황 폰트 사이즈 */

    --label-font-size: 2.3em; /* 라벨 폰트 사이즈 */
    --headcount-font-size: 1.7em; /* 신청인원 폰트 사이즈 */
    --color-label-asterisk: #d90004; /* 라벨 '*'컬러 */

    --submit-font-size: 2.8em; /* submit 폰트 사이즈 */

    --description-font-size: 1em; /* 이벤트 기간, 대상 폰트 사이즈 */
}

#wrap, .form {background-color: #fff;}
.line {display: inline-block; width: 100%; content: ''; height: 1px; background: #1f1f1f;}

/* 신청자 수 CSS */
.remaining-box {padding: 3%; display: flex; align-items: center; justify-content: center; text-align: center; gap: 1em; color: #fff; background-color: #000;}
.remaining-box .person_img {width: 2em;}
.remaining-box .remaining-text {font-size: var(--remaining-font-size); font-weight: 600; line-height: 1;}
.remaining-box .remaining-text .remaining-num {color: #d90004;}

/* Hotevent roulette CSS */
.spinmachine_container {position: relative;}
.spinmachine_container .present_img {z-index: 1; position: absolute; left: 0; bottom: 0;}
.spinmachine_container #spinmachine {position: relative; bottom: 0; padding: 7% 0 7%; width: 100%; text-align: center; background: url("//static.resta.co.kr/event/v_${eventSeq}/bg_01.jpg") no-repeat; background-size: 100%;}
.spinmachine_container #spin-start {z-index: 998; cursor: pointer; position: absolute; width: 89%; height: 76%; top: 47%; left: 50%; transform: translate(-50%, -50%); border-radius: 9999px;}
.spinmachine_container #spin-pin {position: absolute; top: 3.5%; left: 50%; transform: translateX(-50%); width: 7%; z-index: 990;}
.spinmachine_container #spin-img {width: 93%;}
.spinmachine_container .img-area {width: 100%; height: 100%;}
.rotate {animation: rotate 3s cubic-bezier(0.25, 0.25, 0.1, 1); transform: rotate(190deg);} /* 룰렛 애니메이션 */

/* nice-select css */
.nice-select {padding: var(--common-box-padidng); height: auto !important; line-height: normal; font-size: var(--common-font-size); border: 1px solid #b9b9b9; border-radius: 0; background-color: #fff;}
.nice-select:after {border-color: #222;}
.nice-select::before {display: inline-block;
    content: '';
    width: 100%;
    height: 1px;
    background: #818181;
    position: absolute;
    bottom: -20px;
    left: 0px;}

.clear {clear: both;}

.overlay {z-index: 998; position: absolute; top: 0; left: 0; display: none; width: 100%; height: 100%; background: rgba(0, 0, 0, 0.7);}
.popup {z-index: 999; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%);  display: none;}

/* form css */
.form {overflow: hidden; display: none;}
.form .formContents {padding: 6% 5% 1.5%; padding-top: 0; width: 100%;}
.form .form_bg_box {padding: 5% 3%;}
.form .form_box {margin-bottom: 2em; display: grid; gap: 2em;}
.form .form_box .form_row {display: grid; gap: 0.4em;}
.form .form_box .form_row .grid2 {display: grid; grid-template-columns: repeat(2, 1fr); gap: 0.7em;}

/* 개별 form_row */
.form .form_box .form_row.last {display: flex;}
.form .form_box .form_row.last .img-area img {width: 75%;}

/* 공통 라벨 */
.form .form_box .form_row .label_text {display: flex; gap: 0.2em; letter-spacing: -0.04em; font-size: var(--label-font-size); font-weight: 700;}
.form .form_box .form_row .label_text .asterisk {color: var(--color-label-asterisk);}
.form .form_box .form_row .label_text .label_des {font-size: 0.5em; color: var(--color-label-asterisk);}

/* === 패키지 선택 === */
.form .form_box .form_row .package {-webkit-appearance: none; width: 100%; font-family: inherit; font-size: 1.7em; border: 0; color: #000; background-color: transparent;}
/* === 신청자 정보 - 이름, 연락처 === */
.form .form_box .form_row .input_box .inp {padding: var(--common-box-padidng); width: 100%; font-family: inherit; font-size: 1.5em; background-color: #fff; border-bottom: 1px solid #6b6b6b;}
.form .form_box .form_row .input_box .inp::placeholder {color: #000;}
/* === 신청 인원 === */
.form .form_box .form_row .headcount {font-size: 1.5em; font-weight: 600; width: 35%; display: flex ; flex-flow: row wrap; gap: 5%;}
/* 셀렉 박스 기본 */
.form .form_box .form_row .headcount label .inp + .sel_item {position: relative; padding-left: 1.3em; font-weight: 500; color: #000; padding-bottom: 5%;} 
.form .form_box .form_row .headcount label .inp:checked + .sel_item {color: #d90004;}

.form .form_box .form_row .headcount label .inp + .sel_item::before {display: flex; align-items: center; justify-content: center; position: absolute; top: 53%; transform: translateY(-50%); left: 0; width: 1.6em; height: 1.6em; content: '●'; line-height: 0; text-align: center; font-size: 0.6em; border: 2px solid #ccc; border-radius: 999px; color: #fff; background-color: #fff;} /* 셀렉 원 */
/* 셀렉 박스 checked */
.form .form_box .form_row .headcount label .inp:checked + .sel_item::before {border-color: #d90004; color: #d90004;} /* 셀렉 원 */
/* === 연령 입력 === */
.form .form_box .form_row.area_age_container {display: none;}
.form .form_box .form_row.area_age_container .img-area img {width: 65%;}
.form .form_box .form_row.area_age_container.active {display: grid;}
.form .form_box .form_row .area_age {display: grid; grid-template-columns: repeat(5, 1fr); gap: 1em;}
.form .form_box .form_row .area_age .box_age {display: flex; align-items: center; gap: 0.2em; font-size: var(--common-font-size);}
.form .form_box .form_row .area_age .box_age .ipt_age {padding: 12% 5%; width: 100%; text-align: center; font-size: 1.1em; border: 1px solid #ccc;}
.form .form_box .form_row .area_age .box_age .ipt_age + span {font-size: 1.4em;}
.form .form_box .form_row .img-area {margin-bottom: 2%;}
.form .form_box .form_row img {width: 25%;}

/* submit CSS */
.form .submit {margin: 1em auto 0; padding: 0;}
.form .submit input[type="image"] {
    animation: pulsating 0.8s linear infinite;
    -webkit-animation: pulsating 0.8s linear infinite;
}
.form .submit input[type="image"] {width: 100%;}
.form .submit input[type="submit"] {padding: 0.6em 0; width: 100%; text-align: center; font-size: var(--submit-font-size); font-weight: 700; border: none; border-radius: 9999px; color: #fff; background-color: #ff008d;}

/* focus */
.nice-select {border-radius: 0 !important;}
.nice-select:active, .nice-select.open, .nice-select:focus, .form .form_box .form_row .input_box .inp:focus, .form .form_box .form_row .area_age .box_age .ipt_age:focus {border-color: #d90004 !important;}
/* .description {padding: 1em 0; width: 100%; display: flex; gap: 1.4em; align-items: center; justify-content: center; font-size: var(--description-font-size); font-weight: 500; color: #999; background-color: #f7f7f7;} */
.form .description {margin: 2% auto !important;}
.form .description p {margin: 0; font-weight: normal; font-size: 80%;}

.nice-select.wide .current {font-size: 1.6em;}
.nice-select.wide .list .option {font-size: 1.6em;}

#remaining-num {color:#d90004;}

/* 지역 select */
.nice-select.wide.open .list { height: 30vh; overflow: auto;}

@keyframes rotate {
    0% {transform: rotate(10deg);}
    100% {transform: rotate(910deg);}
}

@keyframes pulsating {
    50% {
        transform: scale(0.95);
    }
}

@media screen and (max-width: 768px){
    :root {
        --common-font-size: 3.2vw;
        --remaining-font-size: 4.2vw; /* 신청현황 폰트 사이즈 */
        --label-font-size: 5.2vw; /* 라벨 폰트 사이즈 */
        --headcount-font-size: 4.1vw; /* 신청 인원 폰트 사이즈 */
        --submit-font-size: 6vw; /* submit 폰트 사이즈 */
        --description-font-size: 2.3vw; /* 이벤트 기간, 대상 폰트 사이즈 */
    }
}
@media screen and (max-width: 500px){
    .popup {width: 85%;}

    .subscribe {height: 200px;}
    .subscribe .content, .subscribe .content:last-child{font-size: 80%;}

    .nice-select::before {bottom: -10px;}
    .form .form_box .form_row .input_box .inp {font-size: 1em;}
    .form .form_box .form_row.last .img-area img {width: 60%;}
    .form .form_box .form_row .headcount {width: 80%; font-size: 1em;}
}
@media screen and (max-width: 430px){
    .form .form_box .form_row .package,
    .nice-select.wide .current,
    .nice-select.wide .list .option {font-size: 1em;}
    .nice-select {line-height: 15px !important; height: 100% !important; }
    .form .form_box {gap: 1em;}
}
</style>

<div id="wrap"> 
    <div class="container" data-value="1">
        <div class="spinmachine_container">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>	
            <div id="spinmachine">
                <img id="spin-pin" src="//static.resta.co.kr/event/v_${eventSeq}/roulette_pin.png">
                <div id="spin-start"></div>
                <img id="spin-img" src="//static.resta.co.kr/event/v_${eventSeq}/roulette.png">
            </div>
        </div>
        <!-- <div class="present_img img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div> -->
    </div>

    <div class="overlay"></div>
    <div class="popup">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/popup_01.png"></div>	
    </div>
    <div class="form" data-value="2">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

            <div class="container">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>	
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>	
            </div>

            <div class="description">
                <p id="event-period"></p>
                <div class="ad_txt">안심하세요! 본페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target">대상 : ${resVo.target}</span>
            </div>

            <div class="formContents">
                <div class="form_bg_box">
                    <div class="form_box">
                        <div class="form_row">
                            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/label_00.png"></div>
                            <div class="nice-select wide">
                                <select name="tadd1" class="package" required="">
                                    <option value="" disabled="" selected="" hidden="">패키지 선택</option>
                                    <option value="A패키지">A패키지 - 가족사진 &amp; 리마인드 웨딩 무료촬영</option>
                                    <option value="B패키지">B패키지 - 리마인드 웨딩 무료촬영</option>
                                    <option value="C패키지">C패키지 - 가족사진 무료촬영 </option>
                                    <option value="D패키지">D패키지 - 환갑, 칠순, 팔순 기념 특별 가족사진 무료촬영</option>
                                    <option value="E패키지">E패키지 - 반려견(애완견) 가족사진 무료촬영</option>
                                </select>
                            </div>
                        </div>
    
                        <div class="form_row">
                            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/label_01.png"></div>
                            <div class="grid2">
                                <select name="sido2" id="sido2" required=""></select>
                                <select name="gugun2" id="gugun2" required=""></select>
                                <!-- <span class="line"></span> -->
                                <input type="hidden" name="tadd2" id="dong2" value="00000">
                            </div>
                        </div>
    
                        <label class="form_row">
                            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/label_02.png"></div> <!-- 이름, 전화번호 -->
                            <div class="input_box grid2">
                                <input type="text" name="name" id="name" value="" class="inp" required autocomplete="off" placeholder="이름 입력" />
                                <input type="tel" name="phone" id="phone" value="" class="inp" required autocomplete="off" maxlength="11" placeholder="연락처 입력" />
                            </div>
                        </label>
    
                        <div class="form_row last">
                            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/label_03.png"></div> <!-- 신청 인원 선택 -->
                            <!-- <input type="hidden" name="add3" value=""> -->
                            <div class="headcount">
                                <input type="hidden" name="ex_2" class="ex_2" value="" title="신청 인원" wz-required="">
                                <label><input type="radio" name="tadd3" value="3명" data-mem="3" class="btnMem inp"><div class="sel_item">3명</div></label>
                                <label><input type="radio" name="tadd3" value="4명" data-mem="4" class="btnMem inp"><div class="sel_item">4명</div></label>
                                <label><input type="radio" name="tadd3" value="5명" data-mem="5" class="btnMem inp"><div class="sel_item">5명</div></label>
                                <label><input type="radio" name="tadd3" value="6명" data-mem="6" class="btnMem inp"><div class="sel_item">6명</div></label>
                                <label><input type="radio" name="tadd3" value="7명" data-mem="7" class="btnMem inp"><div class="sel_item">7명</div></label>
                                <label><input type="radio" name="tadd3" value="8명" data-mem="8" class="btnMem inp"><div class="sel_item">8명</div></label>
                                <label><input type="radio" name="tadd3" value="9명" data-mem="9" class="btnMem inp"><div class="sel_item">9명</div></label>
                                <label><input type="radio" name="tadd3" value="10명 이상" data-mem="10" class="btnMem inp"><div class="sel_item">10명이상</div></label>
                            </div>
                            <!-- <span class="line"></span> -->
                        </div>
    
                        <div class="form_row area_age_container">
                            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/label_04.png"></div><!-- 연령 입력 -->
                            <input type="hidden" name="ex_4" class="ex_4">
                            <div class="area_age"></div>
                        </div>
                    </div>
    
                    <div class="agBox">
                        <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                    </div>
                    <div class="agreement">
                        <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;"  target="_blank">개인정보 처리방침</a></div>
                        <h3>개인정보 수집 및 이용 동의</h3>
                        <ol>
                            <li>개인정보 수집주체 : ${resVo.agent}</li>
                            <li>개인정보 수집항목 : ${resVo.objectItems}</li>
                            <li>개인정보 수집 및 이용목적 : ${resVo.agent}에서 ${resVo.objectName} 상담활용(전화,문자)</li>
                            <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>
                        </ol><br>
                        <h3>개인정보 취급 위탁</h3>
                        <ol>
                            <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                            <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                            <br/>
                            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                        </ol>
                    </div>
                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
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
			
			<input type="hidden" id="agent" 		name="agent" 		value="${resVo.agent}"/>
			<input type="hidden" id="objectItems" 	name="objectItems" 	value="${resVo.objectItems}"/>
			<input type="hidden" id="objectName" 	name="objectName" 	value="${resVo.objectName}"/>
        </form>

		<div class="subscribe" data-limit="10" style="display: none;"></div>
    </div>

    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<!-- //INCLUDES -->
<script src="/js/sojaeji.js"></script>
<!-- INCLUDES// -->
<script>
	$(document).ready(function(){
        initDate();/* 기간항목 start */
        
        blockSourceView();//드래그, 우클릭 방지
    });
    
    // 룰렛
    $("#spin-start").on('click', function (e) {
        $('#spin-img').addClass('rotate');

        setTimeout(function () {
            // $('.popup, .overlay').delay(200).fadeIn();
            alert('축하합니다! 1등 당첨!!');

            $('#wrap > .container:nth-child(1)').fadeOut(); 
            $('.form').delay(100).fadeIn();
        }, 3000);
    });
	

	//인원 선택 시 연령칸 추가
    $(".btnMem").bind("click",function(){
        $('.area_age_container').addClass('active');
        if($(this).attr("data-mem") != "10"){
            $('.ex_2').val($(this).attr("data-mem"));
            $(".btnMem").removeClass("active");
            $(this).addClass("active");		

            var _html = '';
            for(var lp=0; lp<$(this).attr("data-mem"); lp++){
                _html += '<div class="box_age"><input type="tel" name="tadd4[]" class="ipt_age phone-number-check" maxlength="2" /><span>세</span></div>';
            }
            $('.ex_4').val("");
            $(".area_age").html(_html);
            
            console.log('연령 input 수:', $('input[name="tadd4[]"]').length);
        }else{
            $(".btnMem").removeClass("active");
            $(this).addClass("active");
            $('.ex_2').val("10");
            var _html = '';
            for(var lp=0; lp<10; lp++){
                _html += '<div class="box_age"><input type="tel" name="tadd4[]" class="ipt_age phone-number-check" maxlength="2" /><span>세</span></div>';
            }			
            $(".area_age").html(_html); 
        }

    $('input[name="tadd4[]"]').on('input change', function() {
        // 공백 제거
        $(this).val($(this).val().replace(/\s/g, ''));
        // 숫자만 입력
        $(this).val($(this).val().replace(/[^0-9]/g, ''));
            // displayChecked(name)
        });
    });
	
    $(function() {
        //주소 
        new sojaeji('sido2', 'gugun2', 'dong2');
    });

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		
        //연령제한 조건
        var _arrAge = new Array();
        $(".ipt_age").each(function(){
            if($(this).val() != "") _arrAge.push(parseInt($(this).val()) * 1);
        });
        _arrAge.sort(function(a,b) { return a-b; });
        _arrAge.reverse();

        if($('input[name="tadd2"]').val()=="00000"){
            alert("지역을 선택해주세요!");
            return false;
        }
        else if (!$('input[name="tadd3"]:checked').val() || !$('input[name="tadd3"]:checked').length){
            alert("신청 인원을 선택해주세요!");
            $('input[name="add3"]:eq(0)').focus();
            return false;
        }
        else if(!$("input[name='tadd4[]']").val()){
            alert("연령을 입력해주세요.");
            // e.preventDefault();
            return false;
        } 
        else if(_arrAge.length < $(".ex_2").val()){
            alert("연령을 입력해주세요.");
            // e.preventDefault();
            return false;
        } 
        else if(_arrAge[0] < 45){
            alert("가족구성원 중 최소 1분은 45세 이상이여야 합니다.");
            // e.preventDefault();
            return false;
        }
		
		/* form id로 proc */
        let procForm = document.getElementById(formId);
        
        let selectedRadio1 = procForm.querySelector('select[name="tadd1"] option:checked');
        if (!selectedRadio1) {
            alert("패키지를 선택해주세요.");
            return;
        } else {
            procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
        }
        
        let selectedRadio2 = procForm.querySelector('input[name="tadd2"]');
        if (!selectedRadio2) {
            alert("지역 항목을 선택해주세요.");
            return;
        } else {
            procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
        }
        
        let selectedRadio3 = procForm.querySelector('input[name="tadd3"]:checked');
        if (!selectedRadio3) {
            alert("인원수를 선택해주세요.");
            return;
        } else {
            procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
        }

		let checkedValues = $('#' + formId + ' input[name="tadd4[]"]').map(function() {
			return $(this).val();
		}).get();
		
		if (checkedValues.length === 0 || checkedValues.includes("")) {
			alert("연령 항목을 모두 입력해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add4']").value = checkedValues;
		}

		
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			,'add3': '인원수'
			// ,'add4[]': '연령'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>