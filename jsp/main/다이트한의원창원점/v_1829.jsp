<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
/* * {font-size: 10px;} */
.page:not(.page[data-value="1"]) {display: none;}
#wrap {background: #424572; overflow: hidden;}
.next-btn {width: 50%; position: absolute; bottom: 5%; left: 50%; transform: translateX(-50%); cursor: pointer;}
.select_btn {width: 30%; margin: 0 auto; cursor: pointer;}

/* 설문영역 */
.question_box {padding: 5% 5% ;}
.question {width: 75%; margin: 0 auto;}
.q_select {display: flex; align-items: center; justify-content: center; gap: 5%; padding: 3% 0 8%;}
.q_select label {}
.q_select label span {font-size: 170%;}

/* db영역 */
.formGroup {padding: 5%;}
.form .table_box {width: 90%; padding: 2% 0;}
.form .table_box.rowMerge table tr:first-child td,
.form .table_box.rowMerge.rowRadius.noHaveLabel table tr:last-child td:last-child {background: #f5f5f5; border-color: #cdcdcd;}

.form .submit {width: 70%; margin: 0 auto;}

/* 실시간 신청 현황 */
.subscribe-wrap {padding: 3% 0;}
.subscribe-wrap .title {font-size: 200%; font-weight: 700; text-align: center; color: #fff; padding-bottom: 3%;}
.subscribe-wrap .marquee-wrap {}
.marquee-wrap .sign {padding: 1% 0; display: flex; width: max-content; gap: 1.5em; padding-bottom: 2em;}
.subscribe {background: none; display: flex; gap: 2%; padding: 0;animation: slide 30s linear infinite; flex-shrink: 0;}
.subscribe .content {border-radius: 1.5em; padding: 1.8em; background-color: #555887; color: #fff; flex-shrink: 0; border-bottom: 0;}
.subscribe .content .msg {font-size: 130%;}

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

/* 신정현황 애니메이션 */
@keyframes slide {
	0% {transform: translateX(0);}
	100% {transform: translateX(-100%);}
}

@media screen and (max-width: 768px) {
    body {font-size: 2.5vw;}
}

@media screen and (max-width: 480px) {
    .q_select label span {font-size: 140%;}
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
            <li>개인정보 수집 및 이용목적 : ${resVo.agent}에서 ${resVo.objectName} 상담활용(문자)</li>
            <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>
        </ol><br/>
        <h3>개인정보 취급 위탁</h3>
        <ol>
            <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
            <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
            <br/>
            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
        </ol>
	</div>	
</div>
<div id="wrap">
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
    </div>

    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8">

            <section class="page" data-value="1">
                <div class="img-area">
                    <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg">
                    <div class="next-btn img-area" onclick="goToNextPage(1,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
                </div>
            </section>

            <section class="page" data-value="2">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
                <div class="question_box">
                    <div class="question img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="5kg 이하"><span>5kg 이하</span></label>
                        <label><input type="radio" name="tadd1" value="5~10kg"><span>5~10kg</span></label>
                        <label><input type="radio" name="tadd1" value="10~15kg"><span>10~15kg</span></label>
                        <label><input type="radio" name="tadd1" value="15kg 이상"><span>15kg 이상</span></label>
                    </div>
                    <div class="select_btn img-area" onclick="pageSelFuc(1,$(this))"><img src="//static.resta.co.kr/event/v_${eventSeq}/next.png"></div>
                </div>
            </section>
            
            <section class="page" data-value="3">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                <div class="formGroup">
                    <div class="img-area text"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.png"></div>
                    <div class="table_box rowBorder rowRadius rowMerge noHaveLabel">
                        <table>
                            <tbody>
                                <tr>
                                    <td><input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름"></td>
                                    <td><input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이"></td>
                                </tr>
                                <tr>
                                    <td colspan="2"><input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호"></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="agBox">
                        <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                    </div>
                    <div class="submit">
                        <input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" />
                    </div>
                    <div class="description">
                        <div class="description-info">
                            <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일까지")?></p>
                            <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                            <span>대상 : ${resVo.target} </span>
                        </div>
                    </div>
                </div>
            </section>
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

    <!-- 신청자 현황 -->
    <div class="subscribe-wrap">
        <div class="title">현재까지 신청자</div>
        <div class="subscribe_group marquee__group subscribe"></div>
    </div>

    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
		getComment('1829');
	});

    // 다음 페이지로 이동
	function goToNextPage(pageNum) {
        $('[data-value="' + pageNum + '"]').fadeOut(function() {
            $('[data-value="' + (pageNum + 1) + '"]').fadeIn();
            $(pageNum).scrollTop(0);
        });
	}
    
    // 버튼 페이지 이동 함수 (설문)
	function pageSelFuc(num, obj) {
        if($('input[name="tadd' + num + '"]').is(':checked')) {
            $('[data-value="' + (num + 1 ) + '"]').fadeOut(function() {
                $('[data-value="' + (num + 2) + '"]').fadeIn();
                $(num).scrollTop(0);
            });
        } else {
            alert('설문을 체크해 주세요.');
        }
	}
    
    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
    });

    //댓글 마퀴
    function returnComment(resultData, meoreData){
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="msg">'+ data[v].memo +'</div>';
                    html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '</div>';
                
                $(obj).append(html);
            }
        });
    }
	
    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
		if (!selectedRadio1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}
		
		// let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
		// if (!selectedRadio2) {
		// 	alert("설문을 선택해주세요.");
		// 	return;
		// } else {
		// 	procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
		// }

		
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
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>