<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {font-family: 'noto serif'; background: #fff;} 
/* 고정버튼 */
.fixed {position: fixed; z-index: 9; bottom: 0%; cursor: pointer;}

/* 하단 form-inner */
.form_inner {background: #ececec; padding: 3.75rem 4rem 3.9375rem;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {}
.formGroup .user_info {display: flex; flex-flow: column; margin-bottom: 2rem;}
.legend {padding-bottom: 0.8125rem; font-weight: 700; font-size: 1.5rem;}
.legend::after {display: inline-block; content: '*'; color: #2860ff; position: relative; top: -2px; left: 2px;}
.formGroup .user_info input { padding: 1.8125rem 0 2rem 1.875rem; border-radius: 0.625rem; border: solid 1px #cecece; background-color: #fff; font-size: 1.25rem;}
/* .formGroup .user_info input::placeholder{color: #bfbfbf;} */

.question_box {display: flex; flex-flow: column; }
.question_box .select_box {padding: 1.8125rem 0 1.8125rem 1.9375rem; border-radius: 0.625rem; border: solid 1px #cecece; background-color: #fff;}
.question_box .select_box .q_select {font-size: 1.25rem; background: none; background: #fff; border: none; width: 95%;}
.question_box .legend::after {}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}

/* 이벤트기간, 안심문구, 대상 영역 */
/* .form .description {color: #fff;} */

/* 개인정보 처리방침 */
/* .form input[type="checkbox"] + span:after {border-color: #fff;} */

/* 타이머 */
.img-container {position: relative;}
.timer_box {position: absolute; top: 5%; left: 50%; transform: translateX(-50%); width: 100%; padding: 0 2.375rem; box-sizing: border-box;}
.timer_box span {position: absolute; top: 18%; color: #fff; font-size: 1.9688rem; font-weight: 700;}
#time {left: 67.5%;}
#minute {left: 76.5%;}
#second {left: 85%;}

/* 슬라이드 */
.swiper-wrapper {}
.swiper-slide img {width: 100%;}

/* 질문 박스 영역 */
.qna_box {padding: 1.8125rem 1.9375rem; background: #363636;}
.qna_box .qna_inner {background: #fff; padding: 1.375rem; border-radius: 1rem; border: solid 1px #e5e5e5;}
.qna_box .qna_content {}
.qna_box .qna_content .question {}
.qna_box .qna_content .question img {width: 100%;}
.qna_box .qna_content .answer {display: none;}
.qna_box .qna_content .answer img {width: 100%;}

/* submit */
.form .submit {width: 95%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

.call_num {text-align: center; font-size: 80%; color: #aaa; margin-top: 3%;}

/* 실시간 신청 현황 */
.subscribe_container {background: #dcfdff; padding: 0 2rem 3.5625rem;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}
.subscribe {height: 250px; overflow: hidden; padding: 1.875rem; background: #fff; border-radius: 0.8em; }
.subscribe_bg {background-color:#1c1c34 ;}
.subscribe .content {display: flex; justify-content: space-between; padding: 0; padding-bottom: 0.75rem; border-bottom: none;}
.subscribe .content > div {margin-right: 8%; font-size: 1rem; padding: 0;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content .text {text-align: center; width: 6.75rem; border-radius: 0.25rem; padding: 0.375rem 0;}
.subscribe .content .text:not(.yellow-bg) {color: #fff;background: #c1c1c1;}
.yellow-bg { background: #35ff1d;}


@media screen and (max-width: 430px){
    .subscribe {height: 100px; }
    .subscribe .content > div {font-size: 1.6rem;}
    .formGroup .user_info input,
    .question_box .select_box .q_select {font-size: 2rem;}
    .timer_box span {top: 22%;}
}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- include -->
<div id="wrap"> 
    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif"></div>
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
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
                <span class="legend">선택 사항</span>
                <div class="select_box">
                    <select class="q_select" name="tadd1" required>
                        <option value="">선택 사항</option>
                        <option value="KT">KT</option>
                        <option value="SK">SK</option>
                        <option value="LG">LG</option>
                        <option value="스카이라이프">스카이라이프</option>
                        <option value="헬로비전">헬로비전</option>
                        <option value="인터넷">인터넷</option>
                        <option value="TV">TV</option>
                        <option value="가전 렌탈">가전 렌탈</option>
                        <option value="기타">기타</option>
                    </select>
                </div>
            </div>

            <div class="agBox">
                <label><input name="agBox" type="checkbox" checked><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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
                <p id="event-period"></p>
                <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target">대상 : ${resVo.target}</span>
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
    </form>
	</div>
    
    <div class="slide_box">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
        <div class="swiper mySwiper">
            <div class="swiper-wrapper">
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                <!-- <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div> -->
            </div>
        </div>
    </div>

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
    <div class="qna_box">
        <div class="qna_inner">
            <div class="qna_content">
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01.png"></div>
                <div class="answer"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_01.png"></div>
            </div>
            <div class="qna_content">
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02.png"></div>
                <div class="answer"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_02.png"></div>
            </div>
            <div class="qna_content">
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03.png"></div>
                <div class="answer"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_03.png"></div>
            </div>
            <div class="qna_content">
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04.png"></div>
                <div class="answer"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_04.png"></div>
            </div>
            <div class="qna_content">
                <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_05.png"></div>
                <div class="answer"><img src="//static.resta.co.kr/event/v_${eventSeq}/img_05.png"></div>
            </div>
        </div>
    </div>
    
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>

    <div class="subscribe_container">
        <div class="subscribe" data-limit="10"></div>
    </div>

    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.jpg"></div>

    <div class="form">
        <form id="form-2" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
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
                <span class="legend">선택 사항</span>
                <div class="select_box">
                    <select class="q_select" name="tadd1" required>
                        <option value="" >선택 사항</option>
                        <option  value="KT">KT</option>
                        <option  value="SK">SK</option>
                        <option  value="LG">LG</option>
                        <option  value="스카이라이프">스카이라이프</option>
                        <option  value="헬로비전">헬로비전</option>
                        <option  value="인터넷">인터넷</option>
                        <option  value="TV">TV</option>
                        <option  value="가전 렌탈">가전 렌탈</option>
                        <option  value="기타">기타</option>
                    </select>
                </div>
            </div>

            <div class="agBox">
                <label><input name="agBox" type="checkbox" checked><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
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


            <div class="submit"><input type="image" onclick="fnForm('form-2');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
        
            <div class="description">
				<p id="event-period"></p>
                <div class="ad_txt">안심하세요! 본페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target">대상 : ${resVo.target}</span>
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
    </form>
	</div>

    <div class="container">
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div> -->
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>

    <!-- <div class="img-area fixed db_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div> -->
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

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		
		/* form id로 proc */
		let procForm = document.getElementById(formId);

		let selectedRadio1 = procForm.querySelector('select[name="tadd1"] option:checked');
		if (!selectedRadio1) {
		    alert("거주지역을 선택해주세요.");
		    return;
		} else {
		    procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}
		
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			// ,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>