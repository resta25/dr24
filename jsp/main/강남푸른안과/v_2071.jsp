<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
/* .pd{padding: 3% 9% 2%;} */

/* .form .question_box{text-align: center; padding:5% 0 3%; background-color: #ffe7e5;}
.form .question_box img{width:100%;}
.form .question_box .question img{margin: 0 auto; width: 87%;}
.form .question_box .q_select label{padding:4% 1% 5%;}
.form .question_box .q_select label span{font-size:30px;} */

/* .form .table_box.rowBorder table th, .form .table_box.rowBorder table td{border-color:#ff7f93;} */

/* .form .formContents{padding:0 0 5%; background-color: #ffe7e5; position: relative; z-index: 5;}
.form .formContents .submit{position: absolute; bottom: 10%; left: 50%; transform: translateX(-50%); width: 80%;} */

/* .form .formContents .bg-box{position: relative; padding:5% 0;}
.form .formContents .bg-box::after{display:block; content:''; width:90%; height: 70%; background-color: #ffd7d9; top: 0; position: absolute;    left: 5%;    z-index: -1; border-radius: 30px;} */

/* .form .table_box table th img{height:65%;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before{border-color:#000;} */

.pd{padding: 0 9%;}

.form{background-color: #eaf1f8;}

/* txt */
.form .img-area.txt{padding: 5% 5% 0;}
/* 화살표 이미지 */
.form .img-area:nth-of-type(2){width: 10%; margin: 4% auto;}

.form .question_box{margin: 3% 3% 5%; padding: 3%; background-color: #ffffff;}
.form .question_box .question img{width: 100%;}
.form .question_box .q_select{margin: 3% 0; display: flex; justify-content: space-evenly; font-size: 200%;}
.form .question_box .q_select input[type="radio"] + span:before{border-radius: 0;}
.form .question_box .q_select input[type="radio"] + span:after{border-color: #005aac;}

.form .formContents{padding:0 0 5%; position: relative; z-index: 5;}
.form .formContents .agBox{color: #ffffff;}
.form .formContents .bg-box{position:relative;margin:5% 3%;background:#343434;border:3px solid #a78a36;}

/* 2024 추가 css */
.form .formContents .description {width:auto;margin:5% 4%;padding:2%;background:#494949;box-sizing:border-box;border-radius:15px;color:#ffffff;text-align:left;}
.form .formContents .description p {color:#f2e2af;}
.form .formContents .line-bar {background:#9b9fa3;width:100%;height:2px;}
.formGroup {padding:5% 4% 0;}
.form .table_box{width:100%;padding:0;background:#ffffff;border-radius:15px;margin-bottom:15px;}
.form .table_box:last-of-type {margin-bottom:0;}
.form .table_box table{border-collapse:separate; margin:0 auto;}
.form .table_box table td {border-radius:8px;background:none;padding:10px 15px;height:auto;color:#000000;}
.form .table_box table td.top {padding:10px 15px 0;font-weight:bold;color:#a78a36;}
.form .inp-phone {width:80%;}
.form .agBox {width:91%;margin:2% auto;text-align:left;}
.form .agBox .btn-agreement {color:#f2e2af;}
.form .submit input[type="image"] {width:100%;}
.form .formContents .user {margin:5% 0;text-align:center;font-size:80%;color:#fff;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color:#fff;}
.submit-wrap {margin:0 4%;}

@media screen and (max-width: 500px){  
    .form .formContents .description p {font-size:85%;}
    .form .description .ad_txt {font-size:80%;}
    .form .formContents .bg-box::after{height: 82%;}
}

@media screen and (max-width: 415px){
    .form .question_box .q_select{font-size: 150%;}

}
</style>
<!--------------------- 광고주 명이 없는 랜딩입니다 !!!! 복사 시 유의하세요 !!!! --------------------->
<div class="overlay"></div>
<div id="wrap"> 
    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div> -->
	</div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="img-area txt"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_0.png"></div>
     
        <div class="question_box">
            <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
            <div class="q_select">
                <label><input type="radio" name="tadd1" value="예"><span>예</span></label>
                <label><input type="radio" name="tadd1" value="아니오"><span>아니오</span></label>
            </div>
            <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
            <div class="q_select">
                <label><input type="radio" name="tadd2" value="50대"><span>50대</span></label>
                <label><input type="radio" name="tadd2" value="60대"><span>60대</span></label>
                <label><input type="radio" name="tadd2" value="70대 이상"><span>70대 이상</span></label>
            </div>
        </div>  

		<div class="formContents">  
            <div class="bg-box">
                <!-- 이벤트 기간 -->
                <div class="description top">
                    <p id="event-period"></p>
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                </div>
                <!-- //이벤트 기간 -->
                <div class="line-bar"></div>
                <!-- DB -->
                <div class="form-box-top">
                    <div class="formGroup">
                        <div class="table_box">
                            <table>
                                <tr>
                                    <td class="top">이름</td>
                                </tr>	
                                <tr>
                                    <td>
                                        <input type="text" name="name" id="name" class="inp" required autocomplete="off"/>
                                    </td>
                                </tr>	
                            </table>
                        </div>
                        <div class="table_box">
                            <table>
                                <tr>
                                    <td class="top">전화번호</td>
                                </tr>	
                                <tr>
                                    <td>
                                        <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" />
                                    </td>
                                </tr>	
                            </table>
                        </div>
                    </div>	
                </div>
                <!-- //DB -->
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
                <div class="img-area submit-wrap">
                    <div class="submit"><input type="image" onclick="fnForm('form-1')" class="btn_submit" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"/></div>
                </div>
            
                <div class="user">
                    <span>대상 :  ${resVo.target}</span>
                </div>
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
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div> 
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
	})

    $('.agBox u').on('click', function() {
        $('.agreeModalBox').fadeIn();
        $('.overlay').fadeIn();
    });

    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
        $('.overlay').fadeOut();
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
		
		let selectedRadio2 = procForm.querySelector('input[name="tadd2"]:checked');
		if (!selectedRadio2) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		}
		
		// let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`);
		// if (!selectedRadio3) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
		// }


		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문'
			,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>