<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
.hide{display:none;}
.page_inner {padding: 10% 15% 0%; height: 100vh;}

/* 개별 css */
#page-1 .page_inner {height: 50vh; padding: 5% 8%;}

/* 첫번째 */
.paging {display: flex; align-items: center; justify-content: space-between; }
.form .agBox {display: flex; flex-direction: column; font-size: 200%; padding: 1em 0; padding-top: 0;}
.form .agBox span, .form .agBox a {display: block;}
.form .agBox span:nth-of-type(2) {text-decoration: underline;}
.paging div {width: 50%; cursor: pointer;}

/* 설문영역 */
.q_select {display: flex;}
.q_select label {width: 50%;}
.q_select label img {width: 100%;}

/* db영역 */
.form .user-info {display: flex; align-items: center; background: #fff; border: 1px solid #dddddd; border-radius: 0.7em; padding: 3% 0 3% 4%; margin-bottom: 2%;}
.form .user-info .legend {font-size: 150%; width: 30%; font-weight: 700;}
.form .user-info .legend::after {content: '*'; color: #5040ff; font-weight: 700; position: relative; left: 5px;}
.form .user-info input {font-size: 150%;}

.form .submit {width: 100%;}
.form .submit input[type="image"] {width: 100%;}

/* 안심문구, 대상, 이벤트기간 */
.form .description .ad_txt {color: #a1a1a1; padding: 5% 0;}
.form .description.bottom {display: flex; align-items: center; justify-content: center; gap: 5%; padding: 3% 0;}
.form .description p, .form .description span {font-weight: normal; font-size: 80%; padding: 0; margin: 0;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 90%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (max-width: 430px) {
    .form .agBox {font-size: 150%;}
    .page_inner {padding: 10% 10% 0%;}
    .form .user-info .legend,
    .form .user-info input {font-size: 130%;}
    .form .description.bottom {flex-direction: column;}
}

@media screen and (max-width: 395px) {
}

</style>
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
        <div class="formContents">
            <section class="page section01" id="page-1">
                <div class="container">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.gif"></div>
                </div>
                <div class="page_inner">
                    <div class="agBox">
                        <span>혜택 안내를 위해</span>
                        <span><b>개인정보 처리방침</b>에 동의해주세요</span>
                        <a href="#" class="btn-agreement">[자세히 보기]</a>
                    </div>
                    <input type="hidden" name="agBox" value="Y" checked>
                    <div class="paging">
                        <div class="close img-area"  onclick="alert('미동의 선택 시 혜택안내를 받으실 수 없습니다.')"><img src="//static.resta.co.kr/event/v_${eventSeq}/next_btn_01.png"></div>
                        <div class="next img-area"  onclick="pageFuc(1,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/next_btn_02.png"></div>
                    </div>
                </div>
            </section>

            <section class="page hide section02" id="page-2">
                <div class="page_inner">
                    <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_01.jpg"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="예" onclick="popup()"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                        <label><input type="radio" name="tadd1" value="아니오" onclick="pageFuc(2,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                    </div>
                </div>
            </section>

            <section class="page hide section03" id="page-3">
                <div class="page_inner">
                    <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_02.jpg"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd2" value="예" onclick="pageFuc(3,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
                        <label><input type="radio" name="tadd2" value="아니오" onclick="alert('수도권 외 거주자는 신청이 불가능합니다.')"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
                    </div>
                </div>
            </section>

            <section class="page hide section04" id="page-4">
                <div class="page_inner">
                    <div class="img-area gage"><img src="//static.resta.co.kr/event/v_${eventSeq}/gage_03.jpg"></div>
                    <div class="description top">
                        <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    </div>
                    <div class="user-box">
                        <div class="user-info">
                            <span class="legend">이름</span>
                            <input type="text" id="name" name="name" class="inp" required="" autocomplete="off" placeholder="이름">
                        </div>
                        <div class="user-info">
                            <span class="legend">나이</span>
                            <input type="tel" id="age" name="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이">
                        </div>
                        <div class="user-info">
                            <span class="legend">연락처</span>
                            <input type="tel" id="phone" name="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처 ('-'없이 입력)">
                        </div>
                    </div>
                    <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
                    <div class="description bottom">
                        <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                        <span>대상 :  ${resVo.target}</span>
                    </div>
                </div>

                <div class="container">
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>	
                </div>
            </section>
            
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
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
	})

    //설문 클릭시 이미지 on/off
    $('input[name*="tadd"]').on('click', function(){
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // 팝업 이벤트
    function popup (){
        alert('수술 받으신 경우 혜택 및 수술은 어렵습니다')
    }

    // 버튼 페이지 이동 함수 (다음)
    function pageFuc(num, obj) {
        // 선택된 라디오 버튼 확인 (section03 페이지일 때)
        // if (num === 3) {
        //     const isChecked = $('input[name="tadd1"]:checked').length > 0;

        //     if (!isChecked) {
        //         alert("설문을 선택해주세요");
        //         return; // 선택되지 않았으면 페이지 이동 안함
        //     }
        // }

        // 페이지 이동 처리
        $('.section0' + num).fadeOut(function() {
            $('.section0' + (num + 1)).fadeIn();
            $(document).scrollTop(0);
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
			,'age': '나이'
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