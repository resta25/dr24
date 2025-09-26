<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

.formContents {padding: 3.2em 4.2em; background: #2b2b2b;}
.db-box {}
.db-box .user-info {border: 1px solid #696969; padding: 0.7em 0 0.7em 1.5em; margin-bottom: 0.5em;}
.db-box .user-info .legend {display: block; color: #fff; font-size: 1.4em; padding-bottom: 0.5em;}
.db-box .user-info .legend::after {content: '*'; display: inline-block; color: #61ff83;}
.db-box .user-info input,
.db-box .user-info textarea {font-size: 1.2em; color: #fff;}
.db-box .user-info textarea {
    background: none; width: 100%; border: none;
    overflow: auto; /* 스크롤 동작은 유지 */
    scrollbar-width: none; /* Firefox */
    height: 5em;
}
/* Chrome, Edge, Safari */
.db-box .user-info textarea::-webkit-scrollbar {
    display: none;
}
.form .agBox {color: #fff; margin: 3% 0; width: 100%; text-align: left;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}

.form .submit {display: flex; align-items: center; gap: 1%;}
.form .submit input[type="image"]:nth-of-type(1){width: 37%; flex-shrink: 0;}
.form .submit a img {width: 100%;}

.img-area img {margin: 0}

@media screen and (max-width: 640px){
}

@media screen and (max-width: 430px){
    .formContents { padding: 3.2em 1.2em;}
}

@media screen and (max-width: 395px){
    #wrap {font-size: 3vw;}
}

</style>
<div id="wrap"> 
    <div class="container">
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <video id="location" playsinline="" muted="" loop="" src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
        <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.gif"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
	</div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
            <div class="formContents">
                <div class="db-box">
                    <div class="user-info">
                        <span class="legend">병의원명</span>
                        <input type="text" name="tadd1" class="inp" required autocomplete="off" placeholder="병의원명을 입력해 주세요.">
                    </div>
                    <div class="user-info">
                        <span class="legend">광고 예산</span>
                        <input type="tel" name="tadd2" class="inp" required autocomplete="off" placeholder="예산을 입력해 주세요.">
                    </div>
                    <div class="user-info">
                        <span class="legend">담당자 이름</span>
                        <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름을 입력해 주세요.">
                    </div>
                    <div class="user-info">
                        <span class="legend">담당자 연락처</span>
                        <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="연락처를 입력해 주세요">
                    </div>
                    <div class="user-info">
                        <span class="legend">문의 내용</span>
                        <textarea name="tadd3" required autocomplete="off" placeholder="문의 내용을 입력해 주세요"></textarea>
                    </div>
                </div>

                <div class="agBox">
                    <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                </div>
                <div class="agreement">
                    <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;"  target="_blank">개인정보 처리방침</a></div>
                    <div class="agreementContent">
                        <h3>개인정보처리방침</h3>
                        <ol>
                            <li>개인정보 수집주체 : ${resVo.agent}</li>
                            <li>개인정보 수집항목 : 이름(회사명), 연락처, 최소 광고 비용, 집행 희망 매체, 콜센터 운영 여부 , 타겟 정보, 일정 정보, 미 인정 조건</li>
                            <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>
                            <br/>
                            <li class="desc">* 상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 컨설팅 참여가 불가능 합니다.</li>
                        </ol>
                    </div>
                </div>

                <div class="submit">
                    <input type="image" onclick="return fnForm('form-1', event);" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png">
					<a id="downloadLink" href="/docDown" download="resta_introduce">
					    <img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png" alt="파일 다운로드">
					</a>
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
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div> -->
		<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});
	
	function fnForm(formId, event) {
		const procForm = document.getElementById(formId);
		if (!procForm) return false;

        const selectedRadio1 = procForm.querySelector(`input[name="tadd1"]`).value;
        if (!selectedRadio1) {
            if (event) event.preventDefault();
            alert("병의원명을 입력해 주세요.");
            $('input[name="tadd1"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='add1']").value = selectedRadio1;
            
        }

        const selectedRadio2 = procForm.querySelector(`input[name="tadd2"]`).value;
        if (!selectedRadio2) {
            if (event) event.preventDefault();
            alert("예산을 입력해 주세요.");
            $('input[name="tadd2"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='add2']").value = selectedRadio2;
        }

        const selectedRadio3 = procForm.querySelector(`input[name="name"]`).value;
        if (!selectedRadio3) {
            if (event) event.preventDefault();
            alert("이름을 입력해 주세요.");
            $('input[name="name"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='name']").value = selectedRadio3;
        }

        const selectedRadio4 = procForm.querySelector(`input[name="phone"]`).value;
        if (!selectedRadio4) {
            if (event) event.preventDefault();
            alert("연락처를 입력해 주세요.");
            $('input[name="phone"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='phone']").value = selectedRadio4;
        }

        const selectedRadio5 = procForm.querySelector(`textarea[name="tadd3"]`).value;
        if (!selectedRadio5) {
            if (event) event.preventDefault();
            alert("문의내용을 입력해 주세요.");
            $('textarea[name="tadd3"]').focus();
            return false;
        } else {
            procForm.querySelector("input[name='add3']").value = selectedRadio5;
        }
        
        if ($('input[name="agBox"]:checked').length === 0) {
            // 체크된 게 없으면
            $('input[name="agBox"]').focus();
            if (event) event.preventDefault();
            alert("개인정보처리방침에 동의해주세요.");
            return false;
        }

        const required = {
            'name': '이름',
            'phone': '전화번호',
            'add1': '설문1',
            'add2': '설문2',
            'add3': '설문3',
            'agBox': '개인정보'
        };

        const result = validateForm(procForm, required);
            return true;
        }
        
        document.getElementById('downloadLink').addEventListener('click', function (e) {
        const isValid = fnForm('form-1', e);
        if (!isValid) {
            e.preventDefault(); // 유효성 실패 → 다운로드 차단
        }
	});
</script> 