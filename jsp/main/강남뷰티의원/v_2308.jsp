<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard';
    font-weight: 400;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Regular.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 600;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-SemiBold.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 700;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Bold.otf') format('opentype');
}
@font-face {
    font-family: 'Pretendard';
    font-weight: 900;
    font-style: normal;
    font-display: swap;
    src: url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Black.woff2') format('woff2'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Black.woff') format('woff'),
         url('https://cdn.jsdelivr.net/gh/fonts-archive/Pretendard/Pretendard-Black.otf') format('opentype');
}
body {overflow: hidden;}
input{letter-spacing: -1px; font-family: 'Pretendard', sans-serif;}
button{margin: 0; padding: 0; background-color: transparent; border: none; cursor: pointer;}

#wrap{max-width: 600px; letter-spacing: -1px; font-family: 'Pretendard', sans-serif;overflow: hidden; display: flex; flex-direction: column;}
.form{flex-grow: 1;}
.page:not(#page-1){display:none;}
.pointColor{color: #fdff3e;}

.icon_box {padding:5% 10% 0;}
.icon_box .icon{max-width: 79px; margin:0 auto;transform: translateY(0%); animation: animate__floundering 1.5s cubic-bezier(.49,.16,.32,.86) infinite;}
.icon_box .shadow{width:20%;margin:2% auto 0;}
@keyframes animate__floundering { 50% {transform: translateY(-15%);} }

.page-1 {position:relative;}
/* popup */
.popup_box {display: none; position: fixed;bottom: -100%;left: 50%;transform: translateX(-50%);width: 100%;max-width: 600px;background: #fff;border-radius: 40px 40px 0 0;z-index: 890;transition: bottom 0.5s ease-in-out;}
.popup_box .close_btn {position:absolute; top:5%; right:5%; width:3%;}
.popup_box .close_btn img{width:100%;}
.popup_box .popup_bar{position:absolute; top:-6%; left:50%; transform: translateX(-50%); width:15%; padding:1% 0; background:#fff; border-radius:50px;}
.popup_box .inner {position:relative;padding:10% 0 0;}
.popup_box .inner .popup_title{padding: 3% 4%; text-align: center; font-size: 2.65rem; line-height: 1.29; letter-spacing: -1.55px; color: #000; font-family: 'Pretendard';}
.popup_box .inner .popup_title .bold {font-weight: bold;}
.popup_box .btn_box{display:flex; justify-content:center; gap:3%; padding:4.7% 10%;}
.popup_box .btn_box a {font-family: 'Pretendard'; max-width: 224px; width: 100%; box-sizing: border-box; border-radius: 22px; padding: 6.2% 11%; font-size: 210%; line-height: 1.3; letter-spacing: -1.83px; text-align: center; color: #7f7f7f; background: #e2e2e2; font-weight: 700;}
/* .popup_box .btn_box .btn_disagree img {width:100%;} */
.popup_box .btn_box a.btn_agree {background-color: #bf4ce7; color: #fff;}

/* paging */
.page .paging{display: flex; justify-content: space-between; padding: 3% 7% 5%;}
.page .paging button{width: 48%; box-sizing: border-box;}
.page .paging button img{width:100%;}
.page .paging button a{display:block;}

/* add 설문 */
.question_box .question {margin: 0 auto; padding: 1rem 0 0; font-size: 165%; font-family: 'Pretendard'; line-height: 1.29; letter-spacing: -1.48px; text-align: center; color: #2b2b2b;}
/* .question_box .question strong {font-weight: 800; color: #ff3e4e;} */
/* #page-2 .question_box .question {padding: 1rem 16.3125rem 0;} */
#page-2 .question_box .q_select {padding-top: 10%;}
#page-2 .question_box .q_select label {font-size: 210%; padding: 8.5% 0;}
.question_box .question img{width: 100%;}
.question_box .q_select {display: flex;  align-items: center; justify-content: center; padding: 5% 0 25%; column-gap: 2.3%; max-width: calc(100% - 12%); width: 100%; margin: 0 auto;}
.question_box .q_select label{width: calc((100% - 4.6%) / 3); display: flex; align-items: center; justify-content: center; border-radius: 30px; padding: 4.75% 0; background-color: #bf4ce7; font-size: 210%; font-weight: 900; line-height: 1.19; letter-spacing: -1.04px; text-align: center; color: #fff;}
.question_box .q_select label img{width: 100%;}

/* db단 */
/* #page-3 .question_box .question{padding: 1rem 14.125rem 0;} */
#page-4 .question_box .question {padding: 1rem 13.6875rem 0;}
.form-group {display: flex; flex-wrap: wrap; column-gap: 7px; row-gap: 12px; margin: 0 auto; padding: 2% 5.6rem 2%;}
.form-group > .item {width: calc((100% - 11px) / 2); background: #f9e8ff; border-radius: 1.5rem; text-align: center; border: 1px solid #be00ff;}
.form-group > .item:nth-child(3) {width: 100%;}
.form-group > .item input::placeholder {color: #f1cbff;}
.form-group > .item .inp{padding: 1rem 0; text-align: center; font-size: 2rem;}
.form-group > .item .label{padding: 5% 4%;}

/* cta 버튼 */
.form .submit{width: 70%; margin: 0 auto; padding: 0;}
.form .submit input[type="image"]{width: 100%;}

.form .agBox{font-size: 100%;color:#000000e6;}
.form .description{padding: 1% 0 10%;}
.form .description p,
.form .description span,
.form .description .ad_txt {font-size: 80%;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 65%; max-width: 500px; box-sizing: border-box; border-radius: 0.3em; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

@media screen and (max-width: 500px){
    .popup_box{border-radius: 20px 20px 0 0;}
    .form-group{gap: 5px; width: 80%;}
    .form .submit{width: 80%;}
    .agreeModalBox {padding: 12% 4% 5%; width: 95%;} /* 모달창 */
    .icon_box .icon {width: 59px;}
    .question_box .q_select label {font-size: 190%;}
    #page-2 .question_box .q_select label {font-size: 180%;}
}
@media screen and (max-width: 415px){
}
@media screen and (max-width: 375px){
}

.full-height {height: calc(var(--vh, 1vh) * 100); height: 100dvh;}

</style>
<div class="overlay"></div>
<div class="agreeModalBox">
	<div class="closeBtn">X</div>          
	<div class="newAgreement">
        <!-- <?php $privacy_url = $this->landing['homepage_url']?$this->landing['homepage_url']:$this->landing['agreement_url'];?> -->
        <div class="button"><a href="${resVo.agreementUrl}" target="_agreement" target="_blank">개인정보처리방침</a></div>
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
<div id="wrap" class="full-height"> 
	<div class="container">		
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <audio id="location" playsinline="" src="//static.resta.co.kr/event/v_${eventSeq}/audio_01.mp3" type="audio/mp3"></audio> 
    </div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="container">
            <div class="icon_box">
                <div class="img-area icon"><img src="//static.resta.co.kr/event/v_${eventSeq}/icon.png"></div>
                <!-- <div class="img-area shadow"><img src="//static.resta.co.kr/event/v_${eventSeq}/shadow_01.png"></div> -->
            </div>
        </div>
		<div class="formContents"> 
            <section class="page" id="page-1">
                <div class="question_box">
                    <div class="question">
                        아래 서비스를 선택하시면 <br />
                        <strong>자세한 지원 혜택 사항</strong>을 <br />
                        받으실 수 있습니다.
                    </div>
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="혜택 신청">혜택<br />신청</label>
                        <label><input type="radio" name="tadd1" value="부분모델 지원하기">부분모델<br />지원하기</label>
                        <label><input type="radio" name="tadd1" value="비용 문의">비용<br />문의</label>
                    </div>
                </div>
                <div class="popup_box">
                    <!-- <div class="popup_bar"></div> -->
                    <div class="inner">
                        <div class="popup_title">
                            안내를 위한 <span class="bold">개인정보 처리 방침</span>에<br>동의해 주세요.
                        </div>
                        <a href="javascript:void(0)" class="close_btn"><img src="//static.resta.co.kr/event/v_${eventSeq}/close.png"></a>
                        <div class="agBox">
                            <input name="agBox" type="checkbox" checked>
                            개인정보 처리 방침 <a href="#" class="agree_txt">[자세히 보기]</a>
                        </div>
                        <input type="hidden" name="agBox" value="Y">
                        <div class="btn_box">
                            <a href="javascript:void(0)" class="btn_disagree">미동의</a>
                            <a href="javascript:void(0)" class="btn_agree">동의</a>
                        </div>
                    </div>
                </div>
			</section>

			<section class="page" id="page-2">
                <div class="question_box">
                    <div class="question">지금 <strong>고민 부위</strong>를 선택해 주세요.</div>
					<div class="q_select">
                    <label><input type="radio" name="tadd2" value="주름">주름</label>
                    <label><input type="radio" name="tadd2" value="처짐">처짐</label>
                    <label><input type="radio" name="tadd2" value="탄력">탄력</label>
					</div>
				</div>              
			</section>

			<!-- <section class="page" id="page-3">
                <div class="question_box">
                    <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_03.png"></div>
					<div class="q_select">
                    <label><input type="radio" name="add3" value="3개"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_07.png"></label>
                    <label><input type="radio" name="add3" value="4개"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_08.png"></label>
                    <label><input type="radio" name="add3" value="기타"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_off_09.png"></label>
					</div>
				</div>              
			</section> -->

			<section class="page" id="page-3">
                <div class="question_box">
                    <div class="question">
                        혜택 받으실<br /><strong>이름과 나이, 연락처</strong>를 입력해 주세요.
                    </div>
                </div>
                <div class="form-group">
                    <div class="item">
                        <input type="text" name="name" id="name" value="" class="inp" required="" autocomplete="off" placeholder="이름">
                    </div>
                    <div class="item">
                        <input type="tel" name="age" id="age" class="inp" required="" autocomplete="off" maxlength="2" placeholder="나이"> <!-- 나이 -->
                    </div>
                    <div class="item">
                        <input type="tel" name="phone" id="phone" value="" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
                    </div>
                </div>
                
                <div class="submit"><input type="image" onclick="fnForm('form-1')" value="" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>
		
                <div class="description">
                    <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span>대상 : ${resVo.target}</span>
				</div>
			</section>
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
        <!-------- 푸터 없는 랜딩입니다. 복사시 주의 !!!! -------->
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>	 -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function(){
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
    })

    function setRealHeight() {
        const realHeight = window.visualViewport?.height || window.innerHeight;
        const vh = realHeight * 0.01;
        document.documentElement.style.setProperty('--vh', `${vh}px`);
    }

    //폰트 사이즈
	function setFontSize(){
		const wrap = document.getElementById('wrap');
		const wrapWidth = wrap.offsetWidth;
	
		// #wrap의 width를 기준으로 font-size 설정
		document.documentElement.style.fontSize = (wrapWidth / 818) * 16 + 'px';
	}
	window.addEventListener('resize', setFontSize);
	setFontSize();

    const $popup = $('.popup_box');
    const $overlay = $('.overlay');
    const $agreeModal = $('.agreeModalBox');
    const $audio = $('#location');

    function playAudio(pageNum) {
        $audio.attr('src', '//static.resta.co.kr/event/v_' + '${eventSeq}' + '/audio_0' + pageNum + '.mp3');
        setTimeout(function() {
            $audio.trigger('play');
        }, 500);
    }

    function goToNextPage(currentPageId) {
        const $current = $(currentPageId);
        $current.fadeOut(() => $current.next().fadeIn());
    }

    function resetRadio(name) {
        $(`input[name="${name}"]`).prop('checked', false).siblings('img').attr('src', (_, src) => src.replace('_on', '_off'));
    }

    $('input[name^="tadd"]:radio').on('click', function () {
        const name = $(this).attr('name');
        const $parent = $(this).parent();
        console.log($parent)
        $parent.css({backgroundColor: '#797979', color: '#fff', borderRadius: '30px'})
        // const $img = $(this).siblings('img');
        // $(this).closest('.q_select').find('img').each((_, el) => {
        //     $(el).attr('src', $(el).attr('src').replace('_on', '_off'));
        // });
        // $img.attr('src', $img.attr('src').replace('_off', '_on'));
    });

    // add1 처리
    $('input[name="tadd1"]').on('click', () => {
        $overlay.fadeIn();
        $popup.show().css('bottom', '-100%').animate({
            bottom: '0'
        }, 500);
        playAudio(1);
    });

    $('.popup_box .close_btn, .overlay').on('click', () => {
        $popup.animate({ bottom: '-100%' }, 500, () => {
            $overlay.fadeOut();
            resetRadio('add1');
        });
    });

    $('.btn_disagree').on('click', () => {
        alert('미동의 시 설문에 참여 하실 수 없습니다.');
    });

    $('.btn_agree').on('click', () => {
        $popup.animate({ bottom: '-100%' }, 500, () => {
            $popup.hide();
            $overlay.fadeOut();
            goToNextPage('#page-1');
            playAudio(2);
        });
    });

    // add2 처리
    $('input[name="tadd2"]').on('click', function () {
        goToNextPage('#page-2');
        playAudio(3);
    });

    $('.agree_txt').on('click', () => {
        $agreeModal.fadeIn();
        $overlay.fadeIn();
    });

    $('.agreeModalBox .closeBtn').on('click', () => {
        $agreeModal.fadeOut();
        // $overlay.fadeOut();
    });

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector('input[name="tadd1"]:checked');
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
	
		/*
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`).value;
		procForm.querySelector("input[name='add2']").value = selectedRadio2;
		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
		procForm.querySelector("input[name='add3']").value = selectedRadio3;
		*/
		
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			, 'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>