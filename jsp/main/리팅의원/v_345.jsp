<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'KCC-DodamdodamR';
    src: url('https://cdn.jsdelivr.net/gh/projectnoonnu/noonfonts_2302@1.0/KCC-DodamdodamR.woff2') format('woff2');
    font-weight: normal;
    font-style: normal;
}
#name{font-family: 'KCC-DodamdodamR';}

.form .description{font-family: 'KCC-DodamdodamR'; width: auto; text-align:left;}
.form .description span{font-size:100%; letter-spacing:-1px; }
.form .description.top{position:absolute; top:39%; left:34%; font-size:25px; font-weight:normal;}
.form .description.bottom{position:absolute; bottom:0%; right:6%; font-size:32px; word-spacing:-1px;}
.form .description.bottom span{ position: absolute; left: 50%;transform: translateX(-50%); line-height:2;width:68%; color: #fff;}


.form .formContents .submit{position:absolute; bottom:8%; right:4%; width:30%;}
.form .formContents .submit input[type="image"]{width:100%;}
.form .formContents .agBox-box{position:absolute; bottom:11%; left:8%; font-family: 'KCC-DodamdodamR'; width: 60%;}
.form .formContents .agBox-box .agBox{letter-spacing:-1px; width:100%; color: #000; font-size: 200%;text-align: left;}
.form .formContents .agBox-box .agBox label{}
.form .formContents .agBox-box .agBox label span{color: #2495bb;}
.form .formContents .agBox-box .agBox label a{font-weight: normal;}
.form .formContents .agBox-box .agBox img{width: 100%;}
.form .btn-agreement{color:#000; }
.form .agreement{position: absolute; max-height: 140px; overflow-y: scroll; margin: 0; font-family: normal; width:100%; z-index: 3;}

.agreeBtn{position:absolute; top:71%; left:34.5%; width:13%; display:block;}

.form .formGroup{position: absolute; top: 8%; left: 5%; width: 92%;}
.form .formGroup .inp{font-size:250%; font-family: 'KCC-DodamdodamR'; position:relative; z-index: 3;}
.form .formGroup .inp::placeholder{color:#dcdcdc; letter-spacing:-1px; font-size:70%;}

.form .formGroup > div{position:relative;}
.form .formGroup > div::after{content:''; display:block; position:absolute; top:0; left:4%; width:100%; height:100%;}
.form .formGroup > div:first-child{margin-left:19%; width:25%; margin-bottom:3%;}
.form .formGroup > div:last-child{margin-left:27%; width:40%;}

@media screen and (max-width: 750px){
    #name{font-size:90%;}
    .form .description.top{font-size:3.257vw;}
    .form .description.bottom{font-size:3.257vw;}
    .form .description.bottom{ width: 42%;}
    .form .formContents .agBox-box{width: 50%;}
	.form .formContents .agBox-box .agBox{font-size: 140%;}
	.form .formGroup .inp{font-size:3.75vw;}
	.form .formGroup .inp::placeholder{font-size:80%;}
    .form .formGroup > div:first-child{margin-bottom:4%;}
}

@media screen and (max-width: 500px){
	
	.form .formContents .submit{bottom:7%;}
	.form .agreement{max-height:80px;}
	.form .formContents .agBox-box .agBox{font-size: 130%;}
}

@media screen and (max-width: 415px){
	.form .formContents .agBox-box{width: 53%;}
}

@media screen and (max-width: 375px){
}
</style>

<div id="wrap"> 
    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">

		<div class="formContents">
            <div class="img-area">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg">
                <div class="description top">
					<span id="event-period"></span><br>				
                </div>
            </div>
            <div class="img-area">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif">
                <div class="description bottom">			
					<span id="target">대상 : </span>
					<img src="//static.resta.co.kr/event/v_${eventSeq}/target.png">
				</div>
            </div>
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
			<div class="img-area">
				<img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg">
				<a href="javascript:void(0);" class="agreeBtn"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></a>
                <div class="formGroup">
					<div>                              
						<input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="홍길동"/>
					</div>						
					<div>
						<input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="01000000000(-없이 입력)"/>
					</div>
                </div>
            </div>
			<div class="agBox-box">		
				<div class="agBox">
					<label><input name="agBox" type="checkbox"><a href="#" class="btn-agreement"><span>개인정보 수집과 이용</span></a>에 동의해야 해요</label>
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
			</div>   
			<span id="name"></span>
			<script>$('[name="name"]').bind('keyup', function() {$('#name').text(this.value);})</script>
			<div class="submit"><input type="image" value="" class="btn_submit" onclick="fnForm('form-1')" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_off.png" /></div>		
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

    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function(){
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
    })

	$('.agreeBtn').bind('click', function() {
		var src = $(this).children('img').attr('src');
		var btn_src = $('.submit').children('input').attr('src');

        if (src.indexOf('_off')>-1){
            $(this).children('img').attr('src', src.replace('_off', '_on'));
			$('.submit').children('input').attr('src', btn_src.replace('_off', '_on'));

			$('input[name="agBox"]').prop('checked',true);
        }
		else if (src.indexOf('_on')>-1){
            $(this).children('img').attr('src', src.replace('_on', '_off'));
			$('.submit').children('input').attr('src', btn_src.replace('_on', '_off'));
			
			$('input[name="agBox"]').prop('checked',false);
        }
	});

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// let tage = procForm.querySelector('input[name="tage"]:checked');
		// if (!tage) {
		// 	alert("연령 항목을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='age']").value = tage.value;
		// }
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		// let selectedRadio1 = procForm.querySelector('input[name="tadd1"]:checked');
		// if (!selectedRadio1) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		// }
	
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
			// ,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>