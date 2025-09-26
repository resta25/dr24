<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
.hide{display:none;}
#wrap {background: #f0f0f0; font-family: 'Pretendard';}
.form {}
#wrap .formContents {height: 150vh;}
section {padding: 3rem 7rem 0; height: 100%; background: #fff;}
.next-btn {}
.next-btn img {width: 100%;}

/* 첫번째 페이지 */
.section01 {padding: 3.5rem 2rem 2rem;}
.form .agBox {width: 100%; font-size: 1.5rem; line-height: 1.2; margin: 4rem 0;}
.form .agBox a {font-weight: normal;}
.next {width: 80%; margin: 0 auto;}
.next img {width: 100%;}

/* 설문영역 */
.question_box {}
.question_box .gage img {width: 100%;} 
.question {width: 80%; margin: 3rem auto;}
.section03 .question {width: 90%;}
.question img {width: 100%;}
.question_box .q_select {margin: 2rem 0;}
.question_box .q_select label {width: 100%; margin-bottom: 0.5rem;}
.question_box .q_select label img {width: 100%;}

/* db영역 */
.form .inp {background: #e0e0e0; border-radius: 1.5rem; font-size: 2rem; padding: 1.5rem; padding-right: 0; margin-bottom: 0.5rem;}

/* 안심문구, 대상, 이벤트기간 */
.form .description {padding: 2% 0;}
.form .description p,
.form .description .ad_txt,
.form .description span {font-size: 70%; font-weight: normal; padding: 0;}

.form .submit {width: 100%; margin: 2rem auto;}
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


@media screen and (max-width: 430px) {
    .form .agBox {margin: 2rem 0; font-size: 1.1rem;}
    #wrap .formContents {height: 100vh;}
    section {padding: 2rem 2rem 0;}
    .form .inp {font-size: 1.5rem; padding: 1rem; padding-right: 0; border-radius: 1rem;}
    .form .submit {margin: 1rem auto;}
}

@media screen and (max-width: 375px) {
    #wrap .formContents {height: 130vh;}
}
</style>
<!-- inculde -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard.css" type="text/css"/>
<!-- inculde -->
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
	<div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">
        
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>

        <div class="formContents">
            <section class="page section01" id="page-1">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
                <div class="agBox">
                    <span>서비스 안내를 위한<br/></span><a href="#" class="btn-agreement">개인정보 처리 방침</a>에 동의해주세요
                </div>
                <input type="checkbox" name="agBox" value="Y" checked>
                <div class="next img-area"  onclick="pageFuc(1,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
            </section>

            <section class="page hide section02" id="page-2">
                <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_01.png"></div>
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" onclick="pageFuc(2,$(this))" value="서울"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                        <label><input type="radio" name="tadd1" onclick="pageFuc(2,$(this))" value="경기도"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                        <label><input type="radio" name="tadd1" onclick="pageFuc(2,$(this))" value="인천"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
                        <label><input type="radio" name="tadd1" onclick="pageFuc(2,$(this))" value="강원도"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_04.png"></label>
                        <label><input type="radio" name="tadd1" onclick="pageFuc(2,$(this))" value="충청도"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
                        <label><input type="radio" name="tadd1" onclick="pageFuc(2,$(this))" value="전라도"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
                        <label><input type="radio" name="tadd1" onclick="pageFuc(2,$(this))" value="경상도"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_07.png"></label>
                    </div>
                </div>
            </section>

            <section class="page hide section03" id="page-3">
                <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_02.png"></div>
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
                    <div class="q_select">
                        <label><input type="checkbox" name="tadd2[]" value="건강보험 (암, 뇌, 심장)"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_08.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="실손의료보험 (실비보험)"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_09.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="태아보험"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_10.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="운전자보험"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_11.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="치아보험"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_12.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="치매&간병 보험"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_13.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="상해보험 (입원, 수술, 상해, 질병)"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_14.png"></label>
                        <label><input type="checkbox" name="tadd2[]" value="모름"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_15.png"></label>
                    </div>
                </div>
                <div class="next-btn" onclick="pageFuc(3,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div>
            </section>

            <section class="page hide section04" id="page-4">
                <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_03.png"></div>
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_03.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd3" onclick="pageFuc(4,$(this))" value="10만원 이하"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_16.png"></label>
                        <label><input type="radio" name="tadd3" onclick="pageFuc(4,$(this))" value="10~15만원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_17.png"></label>
                        <label><input type="radio" name="tadd3" onclick="pageFuc(4,$(this))" value="15~20만원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_18.png"></label>
                        <label><input type="radio" name="tadd3" onclick="pageFuc(4,$(this))" value="20만원 이상"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_19.png"></label>
                        <label><input type="radio" name="tadd3" onclick="pageFuc(4,$(this))" value="모름"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_20.png"></label>
                    </div>
                </div>
                <!-- <div class="next-btn" onclick="pageFuc(4,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_02.png"></div> -->
            </section>

            <section class="page hide section05" id="page-5">
                <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_04.png"></div>
                <div class="formGroup">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_04.png"></div>
                    <div class="user-info">
                        <input type="text" id="name" name="name" class="inp" required="" autocomplete="off" placeholder="이름">
                        <input type="tel" id="phone" name="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호">
                    </div>
                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_03.png"></div>
                    <div class="description">
                        <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                        <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                        <span>대상 :  ${resVo.target}</span>
                    </div>
                </div>
            </section>
            
            <div class="container">
                <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div> -->
                <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>	 -->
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
            <input type="hidden" id="age" 			name="age" value=""/>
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
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
	})

    // 버튼 페이지 이동 함수 (다음)
    function pageFuc(num, obj) {
        // 선택된 라디오 버튼 확인 (section03 페이지일 때)
        if (num === 3) {
            const isChecked = $('input[name="tadd2[]"]:checked').length > 0;

            if (!isChecked) {
                alert("설문을 선택해주세요");
                return; // 선택되지 않았으면 페이지 이동 안함
            }
        }

        // 페이지 이동 처리
        $('.section0' + num).fadeOut(function() {
            $('.section0' + (num + 1)).fadeIn();
            $(document).scrollTop(0);
        });
    }

    //설문 클릭시 이미지 on/off
    $('input[name*="tadd1"], input[name*="tadd3"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });
    $('input[name*="tadd2"]').on('change', function(){
        const $img = $('img', $(this).parent());
        if ($(this).is(':checked')) {
            // 체크되면 _off → _on
            $img.attr('src', $img.attr('src').replace('_off', '_on'));
        } else {
            // 해제되면 _on → _off
            $img.attr('src', $img.attr('src').replace('_on', '_off'));
        }
    });

    let checkedValues = [];
    // 선택 값 출력
        function displayChecked() {
        $('input[name="tadd2[]"]').on('change', function() {
        // 선택된 체크박스들의 value 값 배열로 가져오기
            checkedValues = $('input[name="tadd2[]"]:checked').map(function() {
                return $(this).val();
            }).get();
        });
    }

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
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
		
		let checkedValues;
		checkedValues = $('input[name="tadd2[]"]:checked').map(function() {
			return $(this).val();
		}).get();
		
		if (!checkedValues.length >= 1) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = checkedValues;
            // console.log(checkedValues)
		}
		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`);
		if (!selectedRadio3) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
		}

		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문'
			,'add2': '설문'
			,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>