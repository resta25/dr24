<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>

/* 공통 */
#wrap{min-height:100vh; background-color:#fdfdff; font-family: 'Noto Sans KR', sans-serif;}
#wrap .formContents {}
.form {background: #ffebfb;}
.page {padding-bottom: 10%;}
.hide {display: none;}
.page:not(#page-1){display:none;}
.pointColor{color: #fb157c;}
.next-btn {width: 80%; margin: 0 auto; padding: 5% 0;}

/* 비디오 영역 */
#location {width: 88%; margin: 0 auto; border-radius: 1.5em;}
#location2 {position: absolute; bottom: 30%; left: 50%; width: 80%; transform: translateX(-50%); margin: 0 auto; border-radius: 1.5em;}

/* 설문 영역 */
#page-2 .container {position: relative;}

.question_box {}
.question {width: 45%; margin: 0 auto; padding-bottom: 5%;}
.question img {width: 100%;}
#page-3 .question {width: 95%;}
.q_select {display: flex; flex-flow: row wrap; justify-content: center; gap: 2%; padding: 0 10%;}
.q_select label {width: 49%; margin-bottom: 2%;}
.q_select label img {width: 100%;}

/* db영역 */
.formGroup {padding: 0 10%;}
.form .db-box {padding-bottom: 3%;}
.form .db-box .legend {font-size: 150%; font-weight: 700; width: 20%; flex-shrink: 0;}
.form .db-box .branch,
.form .db-box .user-info {display: flex; align-items: center; background: #fff; border-radius: 0.5em; border: 1px solid #efcae8; padding: 1em 0 1em 2em; margin-bottom: 1%;}
.form .db-box input {font-size: 150%;}
.form .db-box .add-result {color: #005fff; font-weight: 700; font-size: 150%;}

.form .agBox { margin: 3% auto;}

/* 안심문구, 대상, 이벤트기간 */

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

@media screen and (max-width: 640px){

}
@media screen and (max-width: 480px){
    .form .db-box .legend {width: 35%; font-size: 130%;}
    .form .db-box .add-result,
    .form .db-box input {font-size: 130%;}

}
@media screen and (max-width: 390px){

}

@media screen and (max-width: 375px){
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
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">
            <div class="formContents">

                <section class="page" id="page-1">
                    <div class="container">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
                        <video id="location" playsinline autoplay loop muted src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
                        <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
                    </div>
                    <div class="next-btn img-area" onclick="moveNextPage(1)">
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/btn_next.png">
                    </div>
                </section>

                <section class="page" id="page-2">
                    <div class="container">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
                        <video id="location2" playsinline autoplay loop muted src="//static.resta.co.kr/event/v_${eventSeq}/video_02.mp4" type="video/mp4"></video>
                        <script>setTimeout(function(){ $('#location2').trigger('play'); },500);</script>
                    </div>
                    <div class="question_box">
                        <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/q_01.png"></div>
                        <div class="q_select">
                            <label><input type="radio" name="tadd1" value="광명 본점"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_01_off.png"></label>
                            <label><input type="radio" name="tadd1" value="천호점"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_02_off.png"></label>
                            <label><input type="radio" name="tadd1" value="연신내점"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_03_off.png"></label>
                            <label><input type="radio" name="tadd1" value="부천점"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_04_off.png"></label>
                            <label><input type="radio" name="tadd1" value="남양주 다산점"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_05_off.png"></label>
                            <label><input type="radio" name="tadd1" value="일산점"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_06_off.png"></label>
                        </div>
                    </div>
                </section>

                <section class="page" id="page-3">
                    <!-- 광명 -->
                    <div class="question_box">
                        <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                        <div class="q_select">
                            <label><input type="checkbox" name="tadd2[]" value="여성 겨드랑이제모 1회 - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_01_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="비타민주사 (D,C중 택1) - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_02_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 주름보톡스 1부위 - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_03_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="프리미엄 윤곽주사 6CC - 14,500원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_04_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 사각턱보톡스 50유닛 - 15,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_05_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="피코토닝 1회 - 25,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_06_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="아이스토닝+크라이오케어 - 29,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_07_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="인모드 FX+FORMA (얼굴전체) 1회 -144,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_08_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="리쥬란힐러 2CC - 195,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_09_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="울쎄라피 프라임 100샷- 330.000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_01_10_off.png"></label>
                        </div>
                    </div>
                    <!-- 천호 -->
                    <div class="question_box">
                        <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                        <div class="q_select">
                            <label><input type="checkbox" name="tadd2[]" value="프리미엄 윤곽주사 4cc 1부위 - 11,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_01_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 주름보톡스 1부위 - 11,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_02_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="아쿠아필 2단계+팩 - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_03_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 사각턱보톡스 50유닛 - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_04_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="쿨진정관리 - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_05_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="인모드 FX - 49,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_06_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="피코토닝 1회 - 59,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_07_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="턱끝필러 - 59,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_08_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="물광주사 2.5cc-79,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_09_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="리쥬란힐러 2cc-180,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_02_10_off.png"></label>
                        </div>
                    </div>
                    <!-- 연신내 -->
                    <div class="question_box">
                        <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                        <div class="q_select">
                            <label><input type="checkbox" name="tadd2[]" value="피코토닝 1회 - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_01_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="여성 겨드랑이제모 1회-9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_02_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 주름보톡스 1부위 - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_03_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="아쿠아필 2단계 - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_04_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 사각턱보톡스 50유닛 - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_05_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="프리미엄 윤곽주사 4cc - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_06_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="슈링크유니버스 100샷 - 39,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_07_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="물광주사 2.5cc - 59,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_08_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="리쥬란힐러 2CC - 199,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_09_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="울쎄라피프라임 300샷 - 690,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_03_10_off.png"></label>
                        </div>
                    </div>
                    <!-- 부천 -->
                    <div class="question_box">
                        <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                        <div class="q_select">
                            <label><input type="checkbox" name="tadd2[]" value="여성겨드랑이제모 1회 - 4,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_01_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="윤곽주사 1부위 2cc- 4,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_02_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="점제거*기본크기 - 5,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_03_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="아쿠아필 - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_04_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="물광주사 1cc - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_05_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 주름보톡스 1부위 - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_06_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="사각턱보톡스 50유닛 - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_07_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="피코토닝 1회 - 29,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_08_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="인모드FX 1부위- 29,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_09_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="울쎄라 100샷 - 249,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_04_10_off.png"></label>
                        </div>
                    </div>
                    <!-- 남양주 -->
                    <div class="question_box">
                        <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                        <div class="q_select">
                            <label><input type="checkbox" name="tadd2[]" value="윤곽주사 2cc - 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_01_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 주름보톡스 1부위 -9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_02_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 사각턱보톡스 50유닛 - 15,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_03_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="피코토닝+진정팩 - 25,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_04_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="아쿠아필(1,2,3단계)+모델링팩 -29,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_05_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="슈링크유니버스 100샷 - 29,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_06_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="인모드 FX 1부위 - 39,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_07_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="무턱필러 - 49,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_08_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 바디보톡스 100유닛 - 59,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_09_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="리쥬란힐러 2cc -179,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_05_10_off.png"></label>
                        </div>
                    </div>
                    <!-- 일산 -->
                    <div class="question_box">
                        <div class="question"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_04.jpg"></div>
                        <div class="q_select">
                            <label><input type="checkbox" name="tadd2[]" value="얼굴윤곽주사 - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_01_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="아쿠아필+재생관리 - 19,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_02_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="국산 턱보톡스 50유닛 - 20,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_03_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="LDM 물방울리프팅(12분) - 39,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_04_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="토닝+비타민관리+재생 – 49,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_05_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="슈링크 300샷 - 89,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_06_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="시그니처 루비레이저(색소치료) - 90,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_07_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="시그니처 비만주사 매끈S주사- 90,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_08_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="수입 쥬비덤필러 1cc- 190,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_09_off.png"></label>
                            <label><input type="checkbox" name="tadd2[]" value="울쎄라 300샷 – 690,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_06_10_off.png"></label>
                        </div>
                    </div>

                    <div class="formGroup">
                        <div class="db-box">
                            <div class="branch">
                                <span class="legend">희망 지점</span>
                                <span class="add-result"></span>
                            </div>
                            <div class="user-info">
                                <span class="legend">이름</span>
                                <input type="text" name="name" id="name" value="" class="inp" required autocomplete="off" placeholder="이름"/>
                            </div>
                            <div class="user-info">
                                <span class="legend">연락처</span>
                                <input type="tel" name="phone" id="phone" value="" class="inp" required autocomplete="off" maxlength="11" placeholder="연락처"/>
                            </div>
                    </div>

                    <div class="agBox">
                        <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="javascript:void(0);" class="btn-agreement">[자세히 보기]</a>
                    </div>

                        <div class="submit" onclick="fnForm('form-1')"><input type="image" value="" class="btn_submit" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" /></div>

                        <div class="description">
                            <p id="event-period"></p>
                            <div class="ad_txt">안심하세요! ${resVo.agent}에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                            <span>대상 :  ${resVo.target} </span>
                        </div>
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
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
	});

    //add 이미지 on/off 변경
    $('input[name*="tadd"]').bind('click', function() {
        $('label', $(this).parents('.q_select')).each(function(i,t) {
            $('img', t).attr('src', $('img', t).attr('src').replace('_on', '_off'));
        });
        $('img', $(this.parentNode)).attr('src', $('img', $(this.parentNode)).attr('src').replace('_off', '_on'));
    });

    // 다음페이지 이동
    function moveNextPage(page_num){
        var $section = $('#page-'+page_num).closest('section');
        setTimeout(function() {
            $section.hide();
            $section.next().show();
        }, 300);
    }

    //tadd2 중복, 제한 처리
    let checkedValues = [];
    $('input[name="tadd2[]"]').on('change', function () {
        checkedValues = $('input[name="tadd2[]"]:checked').map(function () {
            return $(this).val();
        }).get();

        const count = checkedValues.length;
        // 선택 초과 시 체크 해제 + 알림
        if (count > 5) {
            alert("최대 5개까지 선택할 수 있습니다.");
            $(this).prop('checked', false); // 선택 취소
            return;
        }
    });

    $('input[name="tadd1"]').on('click', function () {
        // 현재 클릭된 input의 label에 active 추가, 나머지 제거
        $('input[name="tadd1"]').closest('label').removeClass('active');
        $(this).closest('label').addClass('active');

        // 클릭된 input의 index 구하기 (형제 label 중 몇 번째인지)
        const index = $('input[name="tadd1"]').index(this);

        // 모든 question_box 숨기고 해당 index 것만 보여주기
        $('#page-3 .question_box').hide().eq(index).fadeIn();

        // 추가 동작이 있다면 여기에...
        moveNextPage(2); // 필요 시 호출 (onclick 대신 JS에서 실행)
    });

    // 설문이미지 on/off
    $('input[name="tadd2[]"]').on('change', function () {
        $('input[name="tadd2[]"]').each(function () {
            const $img = $(this).closest('label').find('img');
            const src = $img.attr('src');

            if ($(this).is(':checked')) {
                $img.attr('src', src.replace('_off', '_on'));
            } else {
                $img.attr('src', src.replace('_on', '_off'));
            }
        });
    });

    // 지점 선택 이벤트처리
    $('input[name="tadd1"]').on('change', function () {
        const selectedValue = $(this).val(); // 선택된 값 가져오기
        $('.add-result').text(selectedValue); // 텍스트로 표시
    });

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
			alert("설문1을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}
		
		if (!checkedValues.length >= 1) {
            console.log(checkedValues.length)
			alert("설문2을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = checkedValues;
		}

		/*
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
		procForm.querySelector("input[name='add3']").value = selectedRadio3;
		*/
		
		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}   
</script>