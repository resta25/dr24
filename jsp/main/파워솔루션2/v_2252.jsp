<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
#wrap {letter-spacing: -1px; position: relative;}

/* db영역 */
.db-box {background: #1c1c1c; padding: 2em 5em 3em;}
.input_box {}
.input_box .input_row {display: flex; align-items: center; justify-content: space-between; margin-bottom: 1em;}
.input_box .input_row .title {font-size: 150%; color: #fff; width: 20%;}
/* 공동 input 입력칸 */
.input_box .input_row input {background: #fff; border-radius: 0.5em; font-size: 150%; padding: 1em; padding-right: 0;}
/* 문의사항 입력칸 */
.input_box .input_row:nth-of-type(4) textarea {background: #fff; border-radius: 0.5em; font-size: 150%; padding: 1em; padding-right: 0;}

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
.form .agBox {color: #fff; font-size: 100%;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}

/* 이벤트기간, 문구, 대상 */
.form .description.top {color: #fff; opacity: 0.7; padding-bottom: 2em;}
.form .description.bottom {color: #fff; opacity: 0.7;}
.form .description.bottom p {font-weight: normal;}

/* submit */
.form .submit {width: 80%; margin: 1em auto;}
.form .submit input[type="image"] {width: 100%;}

/* 실시간 신청 현황 */
.subscribe-wrap {background-color: #000; padding: 0 2em 3em;}
.subscribe {overflow: hidden; height: 250px; background: #fff; border-radius: 0.8em;}
.subscribe .content {padding: 0; padding-bottom: 1.5%; display: flex; align-items: center; font-size: 100%; margin: 1.5% 1%; justify-content: space-between; border-bottom: 1px solid #f3f3f3;}
.subscribe .content > div {width: calc(100% / 4); padding: 0.1em 0;}
.subscribe .content .text { text-align: center; width: 15%;}
.color-bg { background-color: #ff0000; color: #fff; border-radius: 0.3em;}

/* 플로팅 이미지 영역 */
.floatingImg{z-index:999; position:absolute; top:350px; right: 3%; margin-left:2%; width:30%; max-width:215px; cursor: pointer; animation: upDown 1s infinite;}

@keyframes upDown {
    0% { transform: translateY(0); }
    50% { transform: translateY(7%); }
    100% { transform: translateY(0); }
}

@media screen and (max-width: 768px){
}
@media screen and (max-width: 700px){
    .db-box {padding: 2em 2em 3em;}
    .input_box .input_row .title {width: 30%; font-size: 120%;}
    .input_box .input_row input,
    .input_box .input_row:nth-of-type(4) textarea {font-size: 120%;}

    .subscribe {height: 150px;}
    .subscribe .content .date {width: 35%;}
    .subscribe .content .name {width: 10%;}
    .subscribe .content .phone {width: 30%;}
    .subscribe .content .text {width: 25%;}
}

@media screen and (max-width: 430px) {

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
    <div class="container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_05.jpg"></div>
    </div>

    <a href="javascript:void(0);"><img class="floatingImg" src="//static.resta.co.kr/event/v_${eventSeq}/quick_img.png"></a>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

            <div class="db-box">
                <div class="formGroup">
                    <div class="description top">
                        <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    </div>
                    <div class="input_box">
                        <div class="input_row">
                            <div class="title">이름</div>
                            <input type="text" name="name" id="name" value="" class="inp" required="" autocomplete="off" placeholder="홍길동">
                        </div>
                        <div class="input_row">
                            <div class="title">나이</div>
                            <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="60">
                        </div>
                        <div class="input_row">
                            <div class="title">전화번호</div>
                            <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="혜택 안내 받을 연락처">
                        </div>
                        <div class="input_row">
                            <div class="title">문의사항</div>
                            <textarea name="tadd1" id="tadd1" class="inp" rows="5" autocomplete="off" placeholder="필요시"></textarea>
                        </div>
                    </div>
                </div>
                <div class="agBox">
                    <label><input name="agBox" type="checkbox" checked><span>개인정보처리방침</span></label> <a href="${resVo.agreementUrl}" class="btn-agreement" target="_blank" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;" >[자세히 보기]</a>
                </div>
                <div class="submit">
                    <input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.gif">
                </div>

                <div class="description bottom">
                    <p id="event-period"></p>
                    <span class="target">대상 : ${resVo.target}</span>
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
    </div>

    <div class="subscribe-wrap">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_06.jpg"></div>
        <div class="subscribe"></div>
    </div>

    <div class="img-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_07.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_08.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_09.jpg"></div>
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_10.jpg"></div>
    </div>

    <div class="form">
        <form id="form-2" method="POST" accept-charset="utf-8"> 

            <div class="db-box">
                <div class="formGroup">
                    <div class="description top">
                        <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    </div>
                    <div class="input_box">
                        <div class="input_row">
                            <div class="title">이름</div>
                            <input type="text" name="name" id="name" value="" class="inp" required="" autocomplete="off" placeholder="홍길동">
                        </div>
                        <div class="input_row">
                            <div class="title">나이</div>
                            <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="60">
                        </div>
                        <div class="input_row">
                            <div class="title">전화번호</div>
                            <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="혜택 안내 받을 연락처">
                        </div>
                        <div class="input_row">
                            <div class="title">문의사항</div>
                            <textarea name="tadd1" id="tadd1" class="inp" rows="5" autocomplete="off" placeholder="필요시"></textarea>
                        </div>
                    </div>
                </div>
                <div class="agBox">
                    <label><input name="agBox" type="checkbox" checked><span>개인정보처리방침</span></label> <a href="${resVo.agreementUrl}" class="btn-agreement" target="_blank" onclick="window.open(this.href, this.target,'resizable=no, scrollbars=yes, width=1000, height=800, left=200, top=200'); return false;" >[자세히 보기]</a>
                </div>
                <div class="submit">
                    <input type="image" onclick="fnForm('form-2');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.gif">
                </div>

                <div class="description bottom">
                    <p id="event-period"></p>
                    <span class="target">대상 : ${resVo.target}</span>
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
    </div>

    <div class="container">
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div> -->
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script> 
    $(document).ready(function(){
        initDate();/* 기간항목 start */
        getComment(`${eventSeq}`);
        blockSourceView();//드래그, 우클릭 방지
    });
        
    let today = new Date()
    let Year = today.getFullYear()

    function returnComment(resultData, meoreData){
		var today = new Date();   
			var month = today.getMonth() + 1;
			var dateNum;
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in data) {
                var statusText = '신청완료'
                var backgroundClass = statusText === '신청완료' ? 'color-bg' : '';
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="date">'+ Year + '-' + data[v].regDate +'</div>';
                    html += '	<div class="name">'+ data[v].name + '</div>';
                    html += '	<div class="phone">'+ data[v].phone +'</div>';
                    html += '   <div class="text ' + backgroundClass + '">' + statusText + '</div>'; 
                    html += '</div>';
                $(obj).append(html);
            }
		});
	}

	setInterval(function(){
        $('.subscribe .content:first').slideUp(function(){
            $(this).show().parent().append(this)
        })
    },2000);
    // Comment End

    // 스크롤 시 따라오는 이미지
    var currentPosition = parseInt($(".floatingImg").css("top"));
    $(window).scroll(function() {
        var position = $(window).scrollTop(); 
        $(".floatingImg").stop().animate({
            top : position + currentPosition + "px"
        },500);
    });

    // 플로팅버튼 클릭시 db단 이동
    $('.floatingImg').on('click',function(){
        const formOffset = $('#form-1').offset().top;

        $('html, body').animate({
            scrollTop: formOffset
        }, 500); // 500ms 동안 스크롤 이동
    })

    function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		
		/* form id로 proc */
		let procForm = document.getElementById(formId);

        let selectedRadio1 = procForm.querySelector('textarea[name="tadd1"]').value;
        procForm.querySelector("input[name='add1']").value = selectedRadio1;

		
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
		
		validateForm(procForm, required);
	}
</script>