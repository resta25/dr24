<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
#wrap {font-family: "Pretendard-Regular", sans-serif; background: #fff;}
.form.is_pc input[type="checkbox"]:hover + span:before, .form.is_pc input[type="checkbox"]:focus + span:before, .form.is_pc input[type="radio"]:hover + span:before, .form.is_pc input[type="radio"]:focus + span:before {border-color: #fff;}
.form.is_pc input[type="checkbox"] + span:after, .form.is_pc input[type="radio"] + span:after {border-color: #fff;}
.form.is_pc .agreement {color: #000;}
.mark {color: #20ab41;}

/* 하단 form-inner */
.form_inner {padding: 2rem 4rem; background: #f2f2f2;}
.form_inner.is_pc {background-color: #292929; color: #fff;}

/* 이름, 나이, 연락처 입력칸 */
.formGroup {padding-top: 5%;}
.formGroup .db-top {display: flex; gap: 2%; width: 100%;}
.form_inner.is_pc .formGroup .db-top {display: block;}
.formGroup .db-top .user_info.name {width: 60%;}
.form_inner.is_pc .formGroup .db-top .user_info.name {width: 100%;}
.formGroup .db-top .user_info.name .legend {width: 28%;}
.form_inner.is_pc .formGroup .db-top .user_info.name .legend {width: 30%;}
.formGroup .db-bottom .user_info.phone .legend {width: 15%;}
.form_inner.is_pc .formGroup .db-bottom .user_info.phone .legend {width: 30%;}
.formGroup .db-top .user_info.age {width: 38%;}
.form_inner.is_pc .formGroup .db-top .user_info.age {width: 100%;}
.formGroup .user_info {display: flex; align-items: center; margin-bottom: 1.2rem;}
.legend {font-weight: 700;font-size: 1.5rem; width: 30%;}
.legend.is_pc {color: #fff; font-size: 150%;}
/* .legend::after {display: inline-block; content: '*'; color: #22ab41; position: relative; top: -2px; left: 2px;} */
.formGroup .user_info input {padding: 1.325rem 0 1.325rem 1rem; border: 1px solid #757575; background-color: #fff; font-size: 1.25rem; width: 100%;}
.formGroup .user_info input::placeholder{color: #7c7c7c;}
.formGroup.is_pc .user_info input {padding: 2%; border-radius: 10px; border: solid 1px #757575; background-color: #353535; color: #fff;}

/* 개인정보처리방침 영역 */
.form .agBox {margin: 3% auto;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {border-color: #000;}
.form.is_pc input[type="checkbox"] + span:before, .form.is_pc input[type="radio"] + span:before {border-color: #fff;}

/* 이벤트기간, 안심문구, 대상 영역 */
.form .description {padding-top: 3%;}

/* submit */
.form .submit {width: 95%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

/* 결과 영역 */
.arrow {width: 10%; margin: 5% auto 3%;}
.result-box {position: relative;}
#result {position: absolute; top: 20%; left: 21%; font-size: 230%;} 

.notice {text-align: center; font-size: 130%; padding-bottom: 3%;}
.notice.is_pc {color: #fffc00;}


@media screen and (max-width: 810px){
}
@media screen and (max-width: 780px){
}

@media screen and (max-width: 680px){
}

@media screen and (max-width: 480px){
    .form_inner {padding: 1.2rem;}
    .formGroup .user_info input {padding: 1rem 0 1rem 1rem;}
    .formGroup .user_info input,
    .legend {font-size: 1rem;}

    #result {font-size: 130%;}
    .notice {font-size: 100%;}
}

@media screen and (max-width: 375px){
    .formGroup .db-top .user_info.name {width: 57%;}
    .formGroup .db-top .user_info.age {width: 42%;}
}
</style>
<div id="wrap"> 
    <div class="container">
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="img-area pc-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01_pc.jpg"></div>
        <div class="img-area pc-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02_pc.gif"></div>
        <div class="video-box mo-img">
            <video id="location" playsinline autoplay muted src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
            <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
        </div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif"></div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.gif"></div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.jpg"></div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_07.jpg"></div>
    </div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
			<div class="formGroup">
                <div class="notice is_mo">※ 지속적인 섭취가 필요한 제품이므로, 구매 전 꼭 확인 바랍니다.</div>
                <div class="notice is_pc">※ 저렴한 제품으로 일시적인 효과가 목적이신 분은 해당 페이지를 나가주세요.</div>
                <div class="db-top">
                    <div class="user_info name">
                        <span class="legend is_mo">이름</span>
                        <span class="legend is_pc">이름<span class="mark">*</span></span>
                        <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름">
                    </div>
                    <div class="user_info age">
                        <span class="legend is_mo">나이</span>
                        <span class="legend is_pc">나이<span class="mark">*</span></span>
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                    </div>
                </div>
                <div class="db-bottom">
                    <div class="user_info phone">
                    <span class="legend is_mo">연락처</span>
                    <span class="legend is_pc">연락처<span class="mark">*</span></span>
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
                    </div>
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

            <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.gif"></div>
        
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

			<input type="hidden" id="agent" 		name="agent" 		value="${resVo.agent}"/>
			<input type="hidden" id="objectItems" 	name="objectItems" 	value="${resVo.objectItems}"/>
			<input type="hidden" id="objectName" 	name="objectName" 	value="${resVo.objectName}"/>
    </form>
	</div> 

    <div class="container">
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_08.gif"></div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_09.gif"></div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_10.gif"></div>
        <div class="img-area mo-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_11.gif"></div>
    </div>

	<div class="form is_mo">
        <form id="form-2" method="POST" action="./<?=$this->no?>/proc" accept-charset="utf-8"> 

        <div class="form_inner">
			<div class="formGroup">
                <div class="notice">※ 지속적인 섭취가 필요한 제품이므로, 구매 전 꼭 확인 바랍니다.</div>
                <div class="db-top">
                    <div class="user_info name">
                        <span class="legend">이름</span>
                        <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름">
                    </div>
                    <div class="user_info age">
                        <span class="legend">나이</span>
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                    </div>
                </div>
                <div class="db-bottom">
                    <div class="user_info phone">
                        <span class="legend">연락처</span>
                        <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
                    </div>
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

            <div class="submit"><input type="image" onclick="fnForm('form-2');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.gif"></div>
        
            <div class="description">
                <p id="event-period"></p>
                <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                <span class="target">대상 : ${resVo.target}</span>
            </div>
            <div class="img-area arrow"><img src="//static.resta.co.kr/event/v_${eventSeq}/arrow_01.png"></div>
            <div class="result-box">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_12.jpg"></div>
            <span id="result"></span>
            <script>
                $('input[name="name"]').on('keyup', function () {
                    const $form = $(this).closest('.form'); // this input이 속한 .form
                    const value = $(this).val();
                    $form.find('#result').text(value);
                    });
            </script>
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
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div> -->
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(function() {
        var isMobile = /Mobi|Android|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i.test(navigator.userAgent);

        if (isMobile) {
            $('.pc-img').hide();
            $('.is_pc').hide();
            $('.mo-img').show();
            $('.is_mo').show();
            $('.form').removeClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.form_inner').removeClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.notice').removeClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.formGroup').removeClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
        } else {
            $('.mo-img').hide();
            $('.is_mo').hide();
            $('.pc-img').show();
            $('.is_pc').show();
            $('.db_btn').hide();
            $('#wrap').css('padding-bottom', '0');
            $('.form').addClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.form_inner').addClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.notice').addClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가
            $('.formGroup').addClass('is_pc'); // PC일 때 form_inner에 pc 클래스 추가

            // PC일 때 버튼 이미지 파일명을 pc_btn_newSb_01.png 형식으로 변경
            $('.submit input[type="image"]').each(function () {
                var currentSrc = $(this).attr('src');

                // 파일명 추출
                var fileName = currentSrc.split('/').pop(); // 예: btn_newSb_01.gif

                // 확장자 제거 후 이름 수정
                var baseName = fileName.replace(/\.(gif|png)$/i, ''); // btn_newSb_01
                var newBaseName = baseName.replace(/^btn_newSb/, 'btn_newSb_pc'); // btn_newSb_pc_01
                var newFileName = newBaseName + '.png'; // btn_newSb_pc_01.png

                // 새로운 src로 설정
                var newSrc = currentSrc.replace(fileName, newFileName);
                $(this).attr('src', newSrc);
            });
        }
    });

    $(document).ready(function(){
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
    });
	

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
        
        validateForms(procForm, required);
    }
</script>