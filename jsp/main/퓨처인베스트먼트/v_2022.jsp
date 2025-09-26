<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400, 500, 600, 700;
    font-style: normal;
}
.hide{display:none;}
#wrap {color: #1e1e1e; font-family: 'Pretendard-Regular'; letter-spacing: -1px;}
.form {padding: 15% 5% 0; height: 100vh; background: #f4f4f4;}
.pointColor {color: #ff6000;}

/* 첫페이지 */
.icon-img {width: 15%; margin: 0 auto 10%;}
.text_box {text-align: center;}
.text_box .headline {font-size: 280%; font-weight: bold; }
.text_box .desc {font-size: 180%;}
.page-btn {width: 100%; display: flex; align-items: center; justify-content: center; gap: 2%; cursor: pointer;}
.page-btn .agree,
.page-btn .disagree {width: 49%; padding: 0.8em 0; text-align: center; color: #fff; border-radius: 0.3em; font-size: 180%; font-weight: 700;}
.page-btn .agree {background: #ff6000;}
.page-btn .disagree {background: #2d2d2d;}

/* 설문영역 */
.question_box {display: flex; flex-direction: column; align-items: center;}
.num {font-size: 230%; text-align: center; font-weight: 700; padding-bottom: 0.2em; position: relative; width: max-content;}
.num::after {content: ''; display: inline-block; width: 100%; height: 4px; background: #1e1e1e; position: absolute; bottom: 0; left: 50%; transform: translateX(-50%);}
.question {font-size: 230%; text-align: center; font-weight: 700; margin: 5% 0;}
.q_select {width: 85%;}
.q_select label {background: #fff; border: 2px solid #000; padding: 1em 0; border-radius: 0.8em; width: 100%; margin-bottom: 2%;}
.q_select label.active {border:  2px solid #ff6000;}
label .sel-box {padding: 0.5em 0 0.5em 2em;}
label .sel-box .title {display: flex; align-items: center; gap: 3%; padding-bottom: 0.5em;}
label .sel-box .title .sel-btn {display: block; width: 1.5em; height: 1.5em; border-radius: 50%; border: 1px solid #000; position: relative;}
label .sel-box .title .sel-btn.active {border: 1px solid #ff6000;}
label .sel-box .title .sel-btn.active::after {display: inline-block; content: ''; width: 1em; height: 1em; background: #ff6000; border-radius: 50%; position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%);}
label .sel-box .title .sel-name {display: block; font-size: 250%; font-weight: 700;}
label .sel-box .sel-desc {font-size: 125%;}

.form .question_box input { font-size: 150%; padding: 1em 0 1em 2em; border: 2px solid #000; border-radius: 0.5em; width: 80%; background: #fff;}
.next {font-size: 200%; color: #fff; padding: 0.8em 0; width: 87%; background-color: #2d2d2d; border-radius: 0.5em; text-align: center; margin-top: 3%; cursor: pointer;}
.next.active {background: #ff6000;}
.submit.active {background: #ff6000;}

/* 마지막 페이지 */
.benefit-box {background: #fffcd7; padding: 2em 4em; border-radius: 0.8em;}
.benefit-box .headline {font-size: 180%; font-weight: 700; padding-bottom: 5%;}
.benefit-box .desc { display: flex ; align-items: center; gap: 2%; margin-bottom: 2%; padding-left: 5%;}
.benefit-box .desc img {width: 6%;}
.benefit-box .desc span {font-size: 140%;}
/* db영역 */
.user-info {padding: 1.5em 0 0; width: 80%; margin: 0 auto;}
.form .user-info input {background: #fff; border: 2px solid #000; border-radius: 0.5em; padding: 1em; margin-bottom: 2%; font-size: 150%;}
.form .submit {margin: 0 auto; width: 80%;}
.form .submit input[type="submit"] {width: 100%; background: #2d2d2d; font-size: 200%; color: #fff; padding: 0.8em 0; border-radius: 0.5em; text-align: center; cursor: pointer; border: none;}
.form .submit input[type="submit"].active {background: #ff6000;}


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

.form .agBox {width: 100%; margin: 2% auto;}

@media screen and (max-width: 430px) {
    #wrap {font-size: 2.5vw;}
    .form .question_box input {font-size: 180%;}
    .form .agBox {font-size: 100%;}
    .form .description {font-size: 150%;}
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
                <div class="img-area icon-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/ing_car.png"></div>

                <div class="text_box">
                    <p class="headline"><span class="pointColor">장기렌트/리스</span><br>AI 최저가 견적 이벤트</p>
                    <p class="desc">
                        본 이벤트는 전국 렌트리스 빅데이터를 이용하여<br>
                        간단 설문 결과를 토대로 장기렌트 / 리스 최저가 가격을<br>
                        확인하고 <b>최저가 혜택을 받아보는 이벤트</b> 입니다.
                    </p>
                    <p class="desc">신청자 전원에게 최저 견적과 특별혜택을 드립니다</p>
                    <p class="desc">
                        <b>해당 이벤트 참여를 위해<br>
                        개인정보처리방침 동의를 부탁드립니다</b></br>
                    </p>
                </div>

                <div class="page-btn">
                    <div class="agree" onclick="pageFuc(1,$(this))">동의(견적받기)</div>
                    <input type="hidden" name="agBox" value="Y" checked>
                    <div class="disagree" onclick="alert('미동의 시 혜택을 받으실 수 없습니다')">미동의(나가기)</div>
                </div>
            </section>

            <section class="page hide section02" id="page-2">
                <div class="question_box">
                    <div class="num">01</div>
                    <div class="question">원하시는 렌트 유형을<br>선택해주세요</div>
                    <div class="q_select">
                        <label onclick="pageFuc(2,$(this))">
                            <input type="radio" name="tadd1" value="장기렌트">
                            <div class="sel-box">
                                <span class="title">
                                    <span class="sel-btn"><span class="sel-active"></span></span>
                                    <span class="sel-name">장기렌트</span>
                                </span>
                                <span class="sel-desc">
                                    회사의 소유이기 때문에 계약자에게 일체의 보험료,<br>
                                    세금이 발생하지 않습니다(초기비용 없음)
                                </span>
                            </div>
                        </label>
                        <label onclick="pageFuc(2,$(this))">
                            <input type="radio" name="tadd1" value="리스">
                            <div class="sel-box">
                                <span class="title">
                                    <span class="sel-btn"><span class="sel-active"></span></span>
                                    <span class="sel-name">리스</span>
                                </span>
                                <span class="sel-desc">
                                    개인의 소유로 처리되기 때문에 보험료, 세금 모두<br>
                                    개인이 납부해야합니다
                                </span>
                            </div>
                        </label>
                    </div>
                </div>
            </section>

            <section class="page hide section03" id="page-3">
                <div class="question_box">
                    <div class="num">02</div>
                    <div class="question">희망하시는 차종의<br>제조사를 선택해주세요</div>
                    <div class="q_select">
                        <label onclick="pageFuc(3,$(this))">
                            <input type="radio" name="tadd2" value="현대">
                            <div class="sel-box">
                                <span class="title">
                                    <span class="sel-btn"><span class="sel-active"></span></span>
                                    <span class="sel-name">현대</span>
                                </span>
                            </div>
                        </label>
                        <label onclick="pageFuc(3,$(this))">
                            <input type="radio" name="tadd2" value="기아">
                            <div class="sel-box">
                                <span class="title">
                                    <span class="sel-btn"><span class="sel-active"></span></span>
                                    <span class="sel-name">기아</span>
                                </span>
                            </div>
                        </label>
                        <label onclick="pageFuc(3,$(this))">
                            <input type="radio" name="tadd2" value="쌍용">
                            <div class="sel-box">
                                <span class="title">
                                    <span class="sel-btn"><span class="sel-active"></span></span>
                                    <span class="sel-name">쌍용</span>
                                </span>
                            </div>
                        </label>
                        <label onclick="pageFuc(3,$(this))">
                            <input type="radio" name="tadd2" value="쉐보레">
                            <div class="sel-box">
                                <span class="title">
                                    <span class="sel-btn"><span class="sel-active"></span></span>
                                    <span class="sel-name">쉐보레</span>
                                </span>
                            </div>
                        </label>
                        <label onclick="pageFuc(3,$(this))">
                            <input type="radio" name="tadd2" value="수입 차량">
                            <div class="sel-box">
                                <span class="title">
                                    <span class="sel-btn"><span class="sel-active"></span></span>
                                    <span class="sel-name">수입 차량</span>
                                </span>
                            </div>
                        </label>
                    </div>
                </div>
            </section>

            <section class="page hide section04" id="page-4">
                <duv class="question_box">
                    <div class="num">03</div>
                    <div class="question">원하는 차종을 적어주세요</div>
                    <input type="text" name="tadd3" required autocomplete="off" placeholder="원하는 차종을 적어주세요">
                    <div class="next" onclick="pageFuc(4,$(this))">확인</div>
                </duv>
            </section>

            <section class="page hide section05" id="page-5">
                <div class="question_box">
                    <div class="num">04</div>
                    <div class="question">실시간 최저가 견적을 받아보실<br>연락처를 입력해주세요</div>
                    <div class="benefit-box">
                        <div class="headline">본 이벤트 신청자에게만 드리는 <span class="pointColor">3가지 혜택</span></div>
                        <div class="desc">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/ing_check.png">
                            <span>최저가 무료 견적 상담</span>
                        </div>
                        <div class="desc">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/ing_check.png">
                            <span>초기비용 0원, 차량 관리금 0원</span>
                        </div>
                        <div class="desc">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/ing_check.png">
                            <span>각종 차량용품 증정 / 블랙박스, 썬팅 등</span>
                        </div>
                    </div>
                </div>
                <div class="user-info">
                    <input type="text" id="name" name="name" class="inp" required="" autocomplete="off" placeholder="이름을 입력해주세요 ">
                    <input type="tel" id="phone" name="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="전화번호를 입력해 주세요">
                </div>

                <div class="agBox">
                    <span>개인정보수집이용동의</span><a href="#" class="btn-agreement">[자세히 보기]</a>
                </div>

                <div class="submit"><input type="submit" onclick="fnForm('form-1');" value="제출"></div>
                
                <div class="description">
                    <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                    <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 :  ${resVo.target}</span>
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

    // 설문클릭시 on/off (active 추가)
    $(function() {
        $('input[name*="tadd"]').on('change', function() {
            var $label = $(this).closest('label');

            // 모든 label과 sel-btn에서 active 제거
            $('input[name="tadd1"]').closest('label').removeClass('active')
                .find('.sel-btn').removeClass('active');

            // 선택한 항목에 active 추가
            $label.addClass('active');
            $label.find('.sel-btn').addClass('active');
        });
    });

    // 입력값에 따른 active
    $(function () {
        function toggleActive(inputSelectors, buttonSelector) {
            var allFilled = true;

            $(inputSelectors).each(function () {
                if ($(this).val().trim() === '') {
                    allFilled = false;
                    return false; // 루프 중단
                }
            });

            var $button = $(buttonSelector);
            if (allFilled) {
                $button.addClass('active');
            } else {
                $button.removeClass('active');
            }
        }

        // tadd3 입력값 → .next 버튼
        $('input[name="tadd3"]').on('input', function () {
            toggleActive('input[name="tadd3"]', '.section04 .next');
        });

        // name, phone 입력값 → submit 버튼
        $('#name, #phone').on('input', function () {
            toggleActive('#name, #phone', '.submit input[type="submit"]');
        });
    });

    // 버튼 페이지 이동 함수 (다음)
    function pageFuc(num, obj) {
        // 선택된 라디오 버튼 확인 (section03 페이지일 때)
        if (num === 4) {
            const inputVal = $('input[name="tadd3"]').val().trim(); // 공백 제거

            if (inputVal === '') {
                alert("원하는 차종을 입력해주세요");
                return; // 입력값 없으면 이동 안 함
            }
        }

        // 페이지 이동 처리
        setTimeout(function(){
            $('.section0' + num).fadeOut(function() {
                $('.section0' + (num + 1)).fadeIn();
                $(document).scrollTop(0);
            });
        },300)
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
		
        let selectedInput3 = procForm.querySelector('input[name="tadd3"]');
        if (!selectedInput3 || selectedInput3.value.trim() === '') {
            alert("설문을 입력해주세요.");
            return;
        } else {
            procForm.querySelector("input[name='add3']").value = selectedInput3.value.trim();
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