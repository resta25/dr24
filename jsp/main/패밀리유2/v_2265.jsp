<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
* {box-sizing: border-box;}
*::-webkit-scrollbar {display: none;}

body {font-family: 'Pretendard', sans-serif; font-size: 16px;}

.container {overflow: hidden;}

.img-area img {display: block;}

:root {
	--common-font-size: 1.7em;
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

/* 신청자 수 CSS */
.remaining-box {padding: 3%; display: flex; align-items: center; justify-content: center; text-align: center; gap: 1em; color: #fff; background-color: #000;}
.remaining-box .person_img {width: 2em;}
.remaining-box .remaining-text {font-size: var(--remaining-font-size); font-weight: 600; line-height: 1;}
.remaining-box .remaining-text .remaining-num {color: #d90004;}

/* Hotevent roulette CSS */
.spinmachine_container {position: relative;}
.spinmachine_container .present_img {z-index: 1; position: absolute; left: 0; bottom: 0;}
.spinmachine_container #spinmachine {position: relative; bottom: 0; padding: 7% 0 9%; width: 100%; text-align: center; background: url("//static.resta.co.kr/event/v_${eventSeq}/bg_01.jpg") no-repeat; background-size: 100%;}
.spinmachine_container #spin-start {z-index: 998; cursor: pointer; position: absolute; width: 89%; height: 76%; top: 47%; left: 50%; transform: translate(-50%, -50%); border-radius: 9999px;}
.spinmachine_container #spin-pin {position: absolute; top: 3.5%; left: 50%; transform: translateX(-50%); width: 7%; z-index: 990;}
.spinmachine_container #spin-img {width: 93%;}
.spinmachine_container .img-area {width: 100%; height: 100%;}
.rotate {animation: rotate 3s cubic-bezier(0.25, 0.25, 0.1, 1); transform: rotate(190deg);} /* 룰렛 애니메이션 */

/* nice-select css */
.nice-select {padding: var(--common-box-padidng); height: auto !important; line-height: normal; font-size: var(--common-font-size); border: 1px solid #ccc; border-radius: 0; background-color: #f7f7f7;}
.nice-select:after {border-color: #222;}

.clear {clear: both;}

.overlay {z-index: 998; position: absolute; top: 0; left: 0; display: none; width: 100%; height: 100%; background: rgba(0, 0, 0, 0.7);}
.popup {z-index: 999; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%);  display: none;}

/* form css */
.form {overflow: hidden; display: none;}
.form .formContents {padding: 6% 5% 1.5%; padding-top: 0; width: 100%;}
.form .form_bg_box {border-radius: 1em; background-color: #f1f1f1; padding: 7% 6%;}
.form .form_box {margin-bottom: 2em; display: grid; gap: 2em;}
.form .form_box .form_row {display: grid; gap: 0.4em;}
.form .form_box .form_row .grid2 {display: grid; grid-template-columns: repeat(2, 1fr); gap: 0.7em;}
/* 공통 라벨 */
.form .form_box .form_row .label_text {display: flex; gap: 0.2em; letter-spacing: -0.04em; font-size: var(--label-font-size); font-weight: 700;}
.form .form_box .form_row .label_text .asterisk {color: var(--color-label-asterisk);}
.form .form_box .form_row .label_text .label_des {font-size: 0.5em; color: var(--color-label-asterisk);}

/* === 패키지 선택 === */
.form .form_box .form_row .package {-webkit-appearance: none; width: 100%; font-family: inherit; font-size: 1.5em; border: 0; color: #000; background-color: transparent;}
/* === 신청자 정보 - 이름, 연락처 === */
.form .form_box .form_row .input_box .inp {padding: var(--common-box-padidng); width: 100%; font-family: inherit; font-size: var(--common-font-size); border: 1px solid #ccc; background-color: #fff;}
.form .form_box .form_row .input_box .inp::placeholder {color: #000;}
/* === 신청 인원 === */
.form .form_box .form_row .headcount {display: grid; grid-template-columns: repeat(auto-fill, minmax(20%, auto)); gap: 0.7em 0.2em; font-size: var(--headcount-font-size); font-weight: 600;}
/* 셀렉 박스 기본 */
.form .form_box .form_row .headcount label .inp + .sel_item {position: relative; padding-left: 1.3em; font-weight: 500; color: #000;} 
.form .form_box .form_row .headcount label .inp:checked + .sel_item {color: #d90004;}

.form .form_box .form_row .headcount label .inp + .sel_item::before {display: flex; align-items: center; justify-content: center; position: absolute; top: 53%; transform: translateY(-50%); left: 0; width: 1.6em; height: 1.6em; content: '●'; line-height: 0; text-align: center; font-size: 0.6em; border: 2px solid #ccc; border-radius: 999px; color: #fff; background-color: #fff;} /* 셀렉 원 */
/* 셀렉 박스 checked */
.form .form_box .form_row .headcount label .inp:checked + .sel_item::before {border-color: #d90004; color: #d90004;} /* 셀렉 원 */
/* === 연령 입력 === */
.form .form_box .form_row.area_age_container {display: none;}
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
.description {margin: 2% auto !important;}
.description p {margin: 0;}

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
/* 
	.subscribe {height: 200px;} */
	.subscribe .content, .subscribe .content:last-child{font-size: 80%;}
/*	 
	.form .description p,
	.form .description .ad_txt,
	.form .description span {font-size: 65%;} */
}
@media screen and (max-width: 430px){
	.form .form_box .form_row .package,
	.nice-select.wide .current,
	.nice-select.wide .list .option {font-size: 1em;}
	.nice-select {line-height: 15px !important; height: 100% !important; }
	.form .form_box {gap: 1em;}
}


</style>
<script src="/js/sojaeji.js"></script>
<!-- INCLUDES// -->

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
		<form   form id="form-1" method="POST" action="" accept-charset="utf-8"> 

			<div class="container">
				<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>	
			</div>

			 <div class="description">
				<p id="event-period">이벤트 기간 : </p>
				<div class="ad_txt">안심하세요! (주)패밀리유에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
				<span id="target">대상 : ${resVo.target}</span>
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
	
						<div class="form_row">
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
						</div>
	
						<div class="form_row area_age_container">
							<div class="label_text"><span>연령 입력</span><span class="asterisk">*</span><span class="label_des">촬영 인원 중 한분은 45세 이상이어야 합니다.</span></div> <!-- 연령 입력 -->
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
							<li>개인정보 수집주체 : (주)패밀리유 </li>
							<li>개인정보 수집항목 : ${resVo.objectItems}</li>
							<li>개인정보 수집 및 이용목적 : (주)패밀리유에서 ${resVo.objectName} 상담활용(전화,문자)</li>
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

		<div class="container">
			<div class="subscribe" data-limit="10"></div>
		</div>
	</div>

	<div class="container">
		<!-- <div class="description">
			<p>이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
			<span id="target">대상 : </span>
		</div> -->
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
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

		getComment(`${eventSeq}`);
		$('.subscribe').on("click", ".btn_moreSubscribe", function(e) {
			$('.btn_moreSubscribe').prop('disabled', true);
			e.preventDefault();
			getComment(`${eventSeq}`);
		});
	});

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

	// $(".popup").on('click', function (e) {
	//	 $('.popup, .overlay').fadeOut(); 
	//	 $('#wrap > .container:nth-child(1)').fadeOut(); 
	//	 setTimeout(function () {
	//		 $('.form').delay(100).fadeIn();
	//	 }, 100);
	// });

	// 페이지 이동 함수
	//	 function processPageTransition(pageNum) {
	//	 $(`[data-value="${pageNum}"]`).fadeOut(function() {
	//		 $(`[data-value="${pageNum + 1}"]`).fadeIn();

	//		 $('.popup, .overlay').fadeOut(); 
	//	 });
	// }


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
			//displayChecked(name)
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
		}
		validateFormsCustom(procForm, required);
	}

function validateFormsCustom(procForm, required){
	for (let key in required) {
		let input = procForm.querySelector('input[name='+key+']');
		/* 필드 값 체크 */
		if (input && !input.value.trim()) {
			alert(required[key] + "을(를) 입력해주세요."); 
			input.focus();
			return false;
		}
		
		if(key == 'name'){
			/* 금칙어 포함 여부 */
			if (input && containsAbuseWords(input.value)) {
				alert("입력한 내용에 부적절한 단어가 포함되어 있습니다.");
				input.focus();
				return false;
			}
			// 길이 체크 (11자리 숫자)
			if (input.value.length < 2) {
				alert("올바른 이름을 입력해주세요.");
				input.focus();
				return false;
			}
		}
		if(key == 'phone'){
			// 숫자만 입력되었는지 검사 (정규식: 숫자만 허용)
			if (!/^\d+$/.test(input.value)) {
				alert("연락처는 숫자만 입력해야 합니다.");
				input.focus();
				return false;
			}
			// "010"으로 시작하는지 검사
			if (!input.value.startsWith("010")) {
				alert("연락처는 010으로 시작해야 합니다.");
				input.focus();
				return false;
			}
			// 2025.07.08 중간번호 0000~1999 체크
			let middle = input.value.substring(3, 7);
			let middleNum = parseInt(middle, 10);
			if (middleNum >= 0 && middleNum <= 1999) {
				alert("잘못된 전화번호 형식입니다.\n(0000~1999번은 입력할 수 없습니다.)");
				return;
			}
			// 길이 체크 (11자리 숫자)
			if (input.value.length !== 11) {
				alert("연락처는 11자리 숫자로 입력해야 합니다. (예: 01012345678)");
				input.focus();
				return false;
			}
		}
		if (key === 'agBox' && input && input.type === 'checkbox') {
			if (!input.checked) {
				alert("개인정보 수집 및 이용에 관한 내용에 동의해주세요.");
				input.focus();
				return false;
			}
		}
	}
	
	skConfirm2(procForm, required);
}

function skConfirm2 (procForm, required) {
	const params = new URLSearchParams(window.location.search);
	const userId = params.get('userId');
	const cid = params.get('cid');
	if (!userId || !cid) {
		const msg = "evt2265 필수 파라미터 누락: userId=" +userId+", cid=" + cid;
	//	saveNotice('SK', msg);
		alert('요청이 올바르지 않습니다. (userId/cid 누락)');
		validateForms(procForm, required);
		return;
	}
	$.ajax({
		url: '/skReward.ajax',
		method: 'POST',
		data: JSON.stringify({ 
				adKey:'a054a5fc52488cc90f58285e6286e2fbe5f2b5dc0b3c968e634d036cc671e39c'
				, cid : cid
				, userId : userId
				, eventSeq : $('input[name=eventSeq]').val()
				}),
		contentType: 'application/json; charset=utf-8',
		dataType: 'json',
		success: function (data, textStatus, jqXHR) {
			var status = data.httpStatus;
			if (status !== 200 && status !== 400) {
				if (status === 401) {
					alert("적립 권한이 없습니다.");
				} else if (status === 404) {
					alert("해당 광고는 미승인 광고입니다.");
				} else {
					alert(status + "서버 통신 에러입니다.")
				}
				return false;
			}

			const resCd	= data?.resCd;
			const resMsg = data?.resMsg ?? "";

			if (resCd === '0000') {
				
			} else if(resCd === "0003" ){
				alert("유효하지 않는 KEY 값입니다.");
			} else if(resCd === "0004" ){
				alert("해당 광고는 존재하지 않습니다.");
			} else if(resCd === "0005" ){
				alert("유효하지 않는 유저 아이디 값입니다.");
			} else if(resCd === "0006" ){
				alert("유효하지 않는 cid 값입니다. ");
			} else if(resCd === "0007" ){
				alert("캠페인 기간이 아닙니다.");
			} else if(resCd === "0008" ){
				alert("이미 적립 완료된 광고입니다.");
			} else if(resCd === "0001") {
				alert("요청 결과 처리 실패(동의/가입 후 처리완료 후 사용)");
			} else {
				if (resMsg) alert(resMsg);
			}

			validateForms(procForm, required);
		},
		error: function (jqXHR, textStatus, errorThrown) {
			alert("실패 " + jqXHR.textStatus);
		}
	});
	/*
	$.ajax({
		url: 'https://api.wereward.kr/reward/action',
		method: 'POST',
		data: JSON.stringify({ 
				adKey:'a054a5fc52488cc90f58285e6286e2fbe5f2b5dc0b3c968e634d036cc671e39c'
				, cid : cid
				, userId : userId}),
		contentType: 'application/json; charset=utf-8',
		dataType: 'json',
		timeout: 10000,
		success: function (data, textStatus, jqXHR) {
			alert("성공 " + textStatus);
			handleResponse2 (jqXHR.status, data, {userId, cid, procForm, required});
		},
		error: function (jqXHR, textStatus, errorThrown) {
			alert("실패 " + jqXHR.textStatus);
			alert("실패2 " + errorThrown);
			var data;
			try { data = jqXHR.responseJSON || JSON.parse(jqXHR.responseText); } 
			catch { data = {}; return false;}
			handleResponse2 (jqXHR.status, data, {userId, cid, procForm, required});
		}
	});
	*/
}
	function handleResponse2(status, data, { userId, cid, procForm, required }) {
		alert("res.status = " + status);
		alert("data = " + (typeof data === "string" ? data : JSON.stringify(data)));

		// HTTP 레벨 에러 처리
		if (status !== 200) {
			if (status === 401) {
				saveNotice('SK', 'evt2265 권한 없음 (401 Unauthorized), userId : ' + userId + ', cid : ' + cid);
			} else if (status === 404) {
				saveNotice('SK','evt2265 광고가 존재하지 않는 경우(404 not found), userId : ' + userId + ', cid : ' + cid);
			} else if (status === 400) {
			// saveNotice('SK','잘못된 요청 (400), userId : ' + userId + ', cid : ' + cid);
			} else {
				saveNotice('SK', "evt2265 HTTP 에러 " + userId + ", " + cid);
			}
		}

		// 비즈니스 코드 처리
		const resCd	= data?.resCd;
		const resMsg = data?.resMsg ?? "";

		alert("data.resCd = " + resCd);
		alert("data.resMsg = " + resMsg);

		if (resCd === '0000') {
			
		} else if(resCd === "0003" ){
			saveNotice('SK', 'evt2265  code :' + resCd + ', msg : ' + resMsg +', userId : ' + userId + ', cid : ' + cid);
			alert("유효하지 않는 KEY 값입니다.");
		} else if(resCd === "0004" ){
			saveNotice('SK', 'evt2265  code :' + resCd + ', msg : ' + resMsg +', userId : ' + userId + ', cid : ' + cid);
			alert("해당 광고는 존재하지 않습니다.");
		} else if(resCd === "0005" ){
			saveNotice('SK', 'evt2265  code :' + resCd + ', msg : ' + resMsg +', userId : ' + userId + ', cid : ' + cid);
			alert("유효하지 않는 userId 값입니다.");
		} else if(resCd === "0006" ){
			saveNotice('SK', 'evt2265  code :' + resCd + ', msg : ' + resMsg +', userId : ' + userId + ', cid : ' + cid);
			alert("유효하지 않는 cid 값입니다. ");
		} else if(resCd === "0007" ){
			saveNotice('SK', 'evt2265  code :' + resCd + ', msg : ' + resMsg +', userId : ' + userId + ', cid : ' + cid);
			alert("캠페인 기간이 아닙니다.");
		} else if(resCd === "0008" ){
			saveNotice('SK', 'evt2265  code :' + resCd + '\n msg : 이미 적립 완료된 광고입니다.\n userId : ' + userId + ' \n cid : ' + cid);
			alert("이미 적립 완료된 광고입니다.");
		} else {
			saveNotice('SK', 'code :' + resCd + ', msg : ' + resMsg +', userId : ' + userId + ', cid : ' + cid);
			if (resMsg) alert(resMsg);
		}

		validateForms(procForm, required);
	}
</script>
