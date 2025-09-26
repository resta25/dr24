<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
/* 리셋 */
input{font-family: 'Pretendard Variable', 'Pretendard', sans-serif;}
button{margin: 0; padding: 0; background-color: transparent; border: none; cursor: pointer;}
i{font-style: normal;}

/* 공통 */
#wrap{background-color: #fff; letter-spacing: -1px; font-family: 'Pretendard Variable', 'Pretendard', sans-serif; max-width: 600px; height: 100vh; overflow: hidden;}
.form{background-color: transparent;}
.mt-5{margin-top:-5px;}
.page:not(#page-1){display:none;}
.pointColor i {color: #333333;}
.pointColor{color: #c0c0c0;}

.top_container {padding: 5% 15%;}

/* 카운트 */
.daily-count-wrap{position:relative;}
.daily-count-wrap .daily-count{position: absolute; top:28%; left: 50%; transform: translate(-50%, -50%); font-size: clamp(11px, 3.9vmin, 30px); font-weight: 700; color: #fff;}
.daily-count-wrap .daily-count #countNumber {color: #ffce4b;}
/* video */
.video-bg video{width: 100%;}

/* 개인정보 처리방침 */
.form .agBox{position: relative; margin: 3% auto;}

/* paging */
.page .paging{padding:5% 10% 0;}
.page .paging button{width: 100%; transition: transform 0.1s ease-in-out;}
.page .paging button img{width:100%;}
.page .paging button a{display:block;}
.page .paging button:active {transform: scale(0.95);}

/* add 설문 */
.form .question_box .question { padding: 5% 10% 5%;}
.form .question_box .question img{width: 100%;}
.form .question_box .q_select{display: grid; grid-template-columns: repeat(2, 1fr); padding: 0 13% 3%;}
.form .question_box .q_select label{margin: 4%; transition: transform 0.1s ease-in-out;}
.form .question_box .q_select label:active {transform: scale(0.95);}
.form .question_box .q_select label img{width: 100%;}
.form .question_box .benefit{margin: 0 15% 3%;}
.form .question_box .benefit img{width: 100%;}

/* 이전,다음 버튼 */
.paging_btn{display: none; justify-content: space-between; align-items: center; width: 100%; padding: 3% 5% 5%; box-sizing: border-box;}
.paging_btn button{background-color: transparent; cursor: pointer; transition: transform 0.1s ease-in-out;}
.paging_btn img{max-width: 145px; width: 100%;}
.paging_btn button:active {transform: scale(0.95);}
/* 페이지별 위치 수정 */
.page:nth-of-type(2) .paging_btn{padding: 10% 5% 5%;}
.page:nth-of-type(3) .paging_btn{padding: 10% 5% 5%;}
.page:nth-of-type(4) .paging_btn .last{position: relative;}
.page:nth-of-type(4) .paging_btn .last::after{content: ''; position: absolute; background-color: #fff; top: -2px; left: 0; width: 117%; height: 150%; cursor: auto;}

#page-4 .paging_btn {padding: 0 5%;}

/* 진행 상태 */
.progress{display:none; display: block; width: 50%; text-align: center; font-weight: 700; color: #fff; font-size: 130%; font-family: 'Pretendard Variable', 'Pretendard', sans-serif;}

/* db단 */
.form-group {display: flex; flex-flow: column; padding: 0 7%;}
.form-group .item {display: flex; align-items: center; justify-content: space-between; border: 2px solid #94a3b8; border-radius: 0.5rem; padding: 0 3%;}
.form-group .item:nth-child(1) {margin-bottom: 3%;}
.form-group .item.active { border-color: #2364f7; }
.form-group .item .title {width: 25%; font-size: 200%; color: #94a3b8; text-align: right;}
.form-group .inp {padding: 4% 5%; border: 0; font-size: 150%;}
.form-group .inp::placeholder {font-size: 125%; font-weight: 500; line-height: 1.89; letter-spacing: -0.56px; color: #cfcfcf;}
.form-group .item img {width: 5%; height: 5%;}

/* cta 버튼 */
.form .submit{width: 60%; margin: 1% auto;}
.form .submit input[type="image"]{width: 100%;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 65%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Pretendard Variable', 'Pretendard', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (max-width: 500px){
    .form-group{width: 90%; margin: 0 auto; padding: 0; }
    .form-group .item .title {font-size: 150%;}
    .form .submit{width: 80%;}
    .agreeModalBox {padding: 12% 4% 5%; width: 95%;} /* 모달창 */
    .form-group .inp::placeholder {font-size: 110%;}
}

@media screen and (max-width: 415px){
}

@media screen and (max-width: 375px){
}
</style>
<!-- 개인정보처리방침 모달창 -->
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
            <br/>
            <li>개인정보 취급 위탁을 받는자 : (주)모모랩스</li>
            <li>개인정보 취급 위탁을 하는 업무의 내용 : 이벤트, 전산관리 위탁</li>
            <br/>
            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectItems} 상담 및 이벤트 참여가 불가능합니다.</li>
        </ol>
    </div>	
</div>
<div id="wrap"> 
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

		<div class="formContents">
            <section class="page" id="page-1">
                <div class="img-area top_container"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_01.png"></div>
                <div class="video-bg">
                    <video class="video" playsinline="" muted="" loop="" src="//static.resta.co.kr/event/v_${eventSeq}/video.mp4" type="video/mp4"></video>
                    <script>setTimeout(function(){ $('.video').trigger('play') }, 500);</script>
                </div>
                <div class="agBox">
                    <input name="agBox" type="checkbox" checked value="Y">
                    <a href="#" class="btn-agreement">[개인정보 처리방침 자세히 보기]</a>
                </div>
                <div class="paging">
                    <button type="button" class="first"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></button>	
                </div>
			</section>

			<section class="page" id="page-2">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
					<div class="q_select">
						<label><input type="radio" name="tage" value="20"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_01.png"></label>
						<label><input type="radio" name="tage" value="30"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_02.png"></label>
						<label><input type="radio" name="tage" value="40"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_03.png"></label>
						<label><input type="radio" name="tage" value="50"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_04.png"></label>
					</div>
				</div>   
                <div class="paging_btn">
                    <button type="button" class="pre"><img src="//static.resta.co.kr/event/v_${eventSeq}/before.png"></button>
                    <p class="progress"><span class="pointColor"><i>1</i>/3</span></p>
                    <button type="button" class="next"><img src="//static.resta.co.kr/event/v_${eventSeq}/after.png"></button>
                </div>           
			</section>

            <section class="page" id="page-3">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_02.png"></div>
					<div class="q_select">
						<label><input type="radio" name="tadd1" value="이마/헤어라인"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_05.png"></label>
						<label><input type="radio" name="tadd1" value="정수리/가르마"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_06.png"></label>
						<label><input type="radio" name="tadd1" value="여러부위"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_07.png"></label>
						<label><input type="radio" name="tadd1" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_08.png"></label>
					</div>
				</div>   
                <div class="paging_btn">
                    <button type="button" class="pre"><img src="//static.resta.co.kr/event/v_${eventSeq}/before.png"></button>
                    <p class="progress"><span class="pointColor"><i>1</i>/3</span></p>
                    <button type="button" class="next"><img src="//static.resta.co.kr/event/v_${eventSeq}/after.png"></button>
                </div>           
			</section>  

			<section class="page" id="page-4">
                <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/txt_02.png"></div>
                    <div class="form-group">
                        <div class="item">
                            <span class="title">이름</span>
                            <input type="text" name="name" id="name" value="" class="inp" required="" autocomplete="off" placeholder="이름을 입력해주세요">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/check_off.png">
                        </div>
                        <div class="item">
                            <span class="title">연락처</span>
                            <input type="tel" name="phone" id="phone" value="" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/check_off.png">
                        </div>
                    </div>
                </div>
                <div class="submit"><input type="image" onclick="fnForm('form-1')" class="btn_submit animate__animated animate__pulse animate__infinite" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
                <div class="description">
                    <p id="event-period">이벤트 기간 : <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
					<div class="ad_txt">안심하세요!  본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 :  ${resVo.target}</span>
				</div>
                <div class="paging_btn">
                    <button type="button" class="pre"><img src="//static.resta.co.kr/event/v_${eventSeq}/before.png"></button>
                    <p class="progress"><span class="pointColor"><i>1</i>/3</span></p>
                    <button type="button" class="last"><img src="//static.resta.co.kr/event/v_${eventSeq}/after.png"></button>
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

    <div class="container bottom">  
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>	 -->
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>	 -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
    })

    // 설문 Click bind
	$('input[name*=tadd], input[name=tage], button.first').bind('click', function(){
		var page_num = $('.page:visible').index() + 1;
        var numImg = page_num;        
        var $section = $('#page-'+page_num).closest('section');

        setTimeout(function(){
            $section.fadeOut(function(){
                $section.next().fadeIn();
                let next_page_num = $section.next().index() + 1; // 다음 페이지 번호
                $(".audio-area audio").attr('src', "//static.resta.co.kr/event/v_" + eventSeq + "/audio_0" + next_page_num + ".mp3");
                setTimeout(function(){ $(".audio-area audio").trigger('play'); }, 300);
            });
        }, 300);
        
        
        $(".paging_btn").css({display: "flex"});
        $('.progress').show();
        $('.progress i').text(page_num);

        // add 설문을 클릭했다면
        if(!$(this).hasClass('first')){
            $('label', $(this).parents('.q_select')).each(function(i,t) {
                $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
            });
            $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
        }
	});

    // 버튼 페이지 이동 함수
    function validator(idx) {
		var $section = $('#page-'+idx);
        var msg;
		switch(idx) {
            case '2' :  
                msg = '나이대를';  
                if (!$('input:radio', $section).is(':checked')) {
                    alert("고객님의 " + msg + " 선택해 주세요");
                    $('input:radio', $section).eq(0).focus();
                    return false;
                }
                break;
            case '3' :  
                msg = '원하는 모발이식 부위를';  
                if (!$('input:radio', $section).is(':checked')) {
                    alert("고객님의 " + msg + " 선택해 주세요");
                    $('input:radio', $section).eq(0).focus();
                    return false;
                }
                break;
            }
            return true;
	}   
    $('button').on('click', function() {
		var type = this.className;
		var idx = $(this).closest('.page').attr('id').substr(-1);  
        var num = Number(idx);
        var page_num = $('.page:visible').index() + 1;

		switch(type) {
            case 'next': case 'nextBtn' :
                if(!validator(idx)) return;

                $(this).closest('.page').fadeOut(function(){ $(this).closest('.page').next().fadeIn(); });
                
                $('.progress i').text(page_num);
                break;
                
            case 'pre' :    
                $(this).closest('.page').fadeOut(function(){
                    // 1페이지에서는 진행상태 숨기기
                    if(idx - 1 < 2){
                        $('.progress').hide();
                    }
                    $(this).closest('.page').prev().fadeIn();
                });
                $('.progress i').text(page_num - 2);
                break;			
        }  
    });

    // 개인정보처리방침 팝업 관련
	$('.btn-agreement').on('click', function(e) {
        e.preventDefault();
        $('.agreeModalBox').fadeIn();
        $('.overlay').fadeIn();
    });
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
        $('.overlay').fadeOut();
    });

    // db입력 active 설정
    $(document).ready(function () {
        // 이름 입력칸에서 포커스 이동 시 처리
        $('#phone').on('focus', function () {
            // 이름 입력칸에 값이 있는지 확인
            if ($('#name').val().trim() !== '') {
                // 이름 입력칸의 이미지와 테두리 색상 변경
                $('#name').siblings('img').attr('src', '//static.resta.co.kr/event/v_${eventSeq}/check_on.png');
                $('#name').closest('.item').css('border', '2px solid #2364f7');
            }
        });

        // 이름 입력칸에 값이 없을 때 원래 상태로 복구
        $('#name').on('input', function () {
            if ($(this).val().trim() === '') {
                $(this).siblings('img').attr('src', '//static.resta.co.kr/event/v_${eventSeq}/check_off.png');
                $(this).closest('.item').css('border', '2px solid #ccc');
            }
        });

        // 연락처 입력칸에 11자리 입력 시 처리
        $('#phone').on('input', function () {
            const phoneValue = $(this).val().trim();
            if (phoneValue.length === 11) {
                // 연락처 입력칸의 이미지와 테두리 색상 변경
                $(this).siblings('img').attr('src', '//static.resta.co.kr/event/v_${eventSeq}/check_on.png');
                $(this).closest('.item').css('border', '2px solid #2364f7');
            } else {
                // 11자리가 아닌 경우 원래 상태로 복구
                $(this).siblings('img').attr('src', '//static.resta.co.kr/event/v_${eventSeq}/check_off.png');
                $(this).closest('.item').css('border', '2px solid #ccc');
            }
        });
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
		
		let tage = procForm.querySelector('input[name="tage"]:checked');
		if (!tage) {
			alert("연령 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='age']").value = tage.value;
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
			// ,'add2': '설문'
			// ,'add3': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>