<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
@font-face {
    font-family: 'Pretendard-Regular';
    src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
    font-weight: 400;
    font-style: normal;
}
#wrap {font-family: "Pretendard-Regular", sans-serif; height: 100%; overflow: hidden; max-width: 818px;}
/* 고정버튼 */
.fixed {position: fixed; z-index: 9; bottom: 0%; cursor: pointer;}
form input[type="radio"] {appearance: initial;}
.form .submit input[type="image"] {display: block; width: 100%;}

.hide {display: none;}
.container {position: relative; min-height: 100vh; padding-bottom: 10vh;}
.form .inner {position: absolute; top: 1%; left: 50%; transform: translateX(-50%); width: 85%;}
.form .inner .count_box {text-align: center; background: #0c2070; color: #fff; font-size: 1.2rem; padding: 1% 5%; margin: 0 auto 5%; border-radius: 1.5rem; width: max-content;}
.form .inner .count_box #count {color: #ffe400;}

/* 상단 타이머 */
.timer_con {padding: 3.7% 0 4%; text-align: center;}
.timer_box {display: inline-block; border-radius: 999px; background: #F5F5F5; padding: 1.3% 4%; letter-spacing: -0.52px; font-size: 162.5%;}
.timer_box strong {font-weight: 600;}

.main_01 {padding: 0 7.6%;}

/* 첫번째 페이지 */
.form .sel_img {position: relative;}
.form .sel_img .pop_img {position: absolute; top: 5%; left: 50%; transform: translateX(-50%);}
.main_02 {margin: 5.4%; padding-top: 5.2%; border-top: 1px dashed #C5C5C5;}

/* 설문 영역 */
/* #page-1 {padding-bottom: 3%;} */
.sel_box {margin: 6.6% 3%; padding: 4.6% 9.2%; border-radius: 16px; border: 1px solid #E9E9E9; background: #F8F8F8;}
.sel_box .txt {font-size: 260%; font-weight: 300; letter-spacing: -0.84px; text-align: center;}
.sel_box strong {font-size: 100%; font-weight: 600; letter-spacing: -0.84px;}
.sel_box .category_box {display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; margin-top: 2%;}
.btn_category {border-radius: 999px; border: 1.5px solid #E9E9E9; background: #FFF; font-size: 187%; letter-spacing: -0.6px; padding: 5% 0; cursor: pointer; transition: all 0s ease; -webkit-transition: all 0s ease; text-align: center;}
.btn_category.active {border-color: #177CF0; background-color: #177CF0; color: #fff;}

.page-sub .question_box {background-color: #EFF8FF; padding: 4.6% 10.2% 7.1%;}
.sel_cat {position: relative; display: block; margin-bottom: 18px; padding-left: 40px; font-size: 225%; font-weight: 600; letter-spacing: -0.72px;}
.sel_cat::before {content: ''; position: absolute; top: 50%; left: 0; transform: translateY(-50%); width: 30px; height: 30px; background: url("//static.resta.co.kr/event/v_${eventSeq}/icon.png"); background-size: 100%;}
.page-sub .label_box {display: grid; grid-template-columns: repeat(2, 1fr); gap: 12px;}
.label_box label {padding: 11% 0; font-size: 187%; text-align: center; flex-direction: column; border-radius: 10px; border: 1.5px solid #E9E9E9; background: #FFF; color: #414141;}
.label_box label strong {display: block;}

.count {position: absolute; top: -24%; right: 2.5%; z-index: 1; width: 7%; height: 48%; background: #E41518; color: #fff; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 250%; font-weight: 600; line-height: 1;}

/* next-btn */
.form .next_btn {width: 40%; position: absolute; bottom: 2%; left: 50%; transform: translateX(-50%); cursor: pointer;}
.form .next_btn img {width: 100%;}

/* 두번째 페이지 */
.page_overlay {z-index: 997; position: absolute; top: 0; left: 0; display: none; width: 100%; height: 120%; background: rgba(0, 0, 0, 0.20);}
.popup {z-index: 998; max-width: 700px; width: calc(95% - 4%); padding: 2.4% 2%; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%);  display: none; border-radius: 20px; border: 1px solid #F8F8F8; background: #FFF; box-shadow: 0px 6px 10px 0px rgba(0, 0, 0, 0.08); box-sizing: border-box;}
.popup:not(.popup-sub) .txt_01 {text-align: center; font-size: 280%; font-weight: 700; letter-spacing: -0.92px; color: #177CF0; margin-bottom: 3%;}
.popup:not(.popup-sub) .label_box {margin-bottom: 3.9%;}
.popup:not(.popup-sub) .label_box label {width: 100%; padding: 1.5% 0; background-color: #F8F8F8; word-break: keep-all; display: flex; flex-direction: column; align-items: center; justify-content: center; font-size: 125%;}
.popup:not(.popup-sub) .label_box label + label {margin-top: 1%;}

.popup-sub {padding: 2.4% 1.5%;}
.popup-sub .txt {text-align: center; color: #161616; font-size: 280%; font-weight: 300; letter-spacing: -0.92px;}
.popup-sub .txt strong {font-weight: 700;}
.popup-sub .sel_cat {border-top: 1px solid #E9E9E9; padding: 3% 0; margin-top: 3.78%; margin-bottom: 0; text-align: center; color: #177CF0; text-align: center; font-size: 200%; font-weight: 600; letter-spacing: -0.64px;}
.popup-sub .sel_cat::before {display: none;}
.popup-sub .question_box {text-align: center;}
.popup-sub .label_box label {display: block; padding: 2.2% 0; color: #414141; text-align: center; font-size: 188%; background-color: #F8F8F8; border: none;}
.popup-sub .label_box label + label {margin-top: 1%;}
.popup-sub .label_box label input {font-weight: 400; line-height: 1.27; letter-spacing: -0.6px;}
.popup-sub .label_box label input + img {display: inline-block; margin-right: 8px;}
.popup-sub .label_box label:hover, .popup-sub .label_box label.active {background-color: #DAF0FF;}
.popup-sub .label_box label:hover input, .popup-sub .label_box label.active input {font-weight: 600;}

/* 이름, 나이, 연락처 칸 */
.db_box + .db_box {border-top: 1px solid #E9E9E9; padding-top: 3.2%; margin-top: 2%;}
.db_box .input_row {display: flex; gap: 1%; width: 100%; margin-bottom: 2%;}
.db_box .user_info {width: calc(100% / 2);}
.db_box .user_info .title,
.db_box .legend {display: block; font-size: 100%; font-weight: 700;}
.db_box .user_info input,
.db_box select.q_select {height: auto; padding: 2% 3%; font-size: 125%; border: 1px solid #C5C6CC; border-radius: 5px; margin-top: 3%;}
.db_box select.q_select {width: 100%; padding: 1% 1.25%; font-size: 110%; margin-top: 1.5%;}
.db_box select.q_select:focus {color: #000;}
.db_box select.q_select option:first-child {color: #9D9D9D;}
.db_box .user_info input::placeholder {font-size: 90%; color: #9D9D9D;}

/* 개인정보처리방침 */
.form .agBox {margin: 3.5% auto 2%;}

/* 이벤트기간, 안심문구, 대상 */
.form .description {padding-bottom: 3%;}
.form .description p,
.form .description .ad_txt,
.form .description span {font-size: 70%; font-weight: 400;}

.form .submit {width: 50%; margin: 0 auto;}

/* 신청자 현황 */
/* 비용 결과 */
.form .result {margin: 0 auto; width: 100%; margin-bottom: 2%; position: relative;}
.form .result .value {display: flex; position: absolute; left: 4%; top: 50%; transform: translateY(-50%); width: 100%;}
.form .result .value .add_value {font-size: 120%; background-color: #339dff; border-radius: 0.8rem; width: 12%; padding:2% 1%;
text-align: center; color: #fff; cursor: pointer; display: none; margin: 0;}
#result-name, .empty {width: 25%; border-radius: 2px; border: 1px solid #E9E9E9; background: #FFF; padding: 1% 0; min-height: 20px; line-height: 20px;}
.form .result{background: #F8F8F8; padding: 2% 0px; border-radius: 6px; text-align: center; height: 100%; display: flex; align-items: center; justify-content: center;}

.form .result .value .add1_value {margin-right: 2%;}

/* 모달창 - 개인정보처리방침 */
.overlay {z-index: 888; position: fixed; display: none; width: 100vw; height: 100%; opacity: 0.5; background-color: #000;}
.agreeModalBox {z-index: 999; display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); padding: 60px 30px 40px; width: 65%; max-width: 500px; box-sizing: border-box; border-radius: 10px; font-family: 'Noto Sans KR', sans-serif; background-color: #f5f6f7; box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;}
.agreeModalBox .closeBtn {position: absolute; top: 0; right: 2%; padding: 2%; cursor: pointer; font-size: 25px; color: #5e5e5e;}
.agreeModalBox .newAgreement {position: relative; padding: 2% 4%; height: 150px; overflow-y: scroll; border: 1px solid #dadada;}
.agreeModalBox .newAgreement .button {position: absolute; right: 3%; width: 95px;}
.agreeModalBox .newAgreement .button a {display: block; padding: 1%; text-align: center; font-size: 10px; background-color: #e2e2e2;}
.agreeModalBox .newAgreement .button a:focus {background-color: #dadada;}
.agreeModalBox .newAgreement h3 {margin: 1% 0; font-size: 11px;}
.agreeModalBox .newAgreement ol li {line-height: 12px; font-size: 10px;}

.btn_confirm {background-color: #177CF0; font-size: 250%; color: #fff; border-radius: 12px; margin-top: 2%; padding: 0 10%; transition: 0s; cursor: pointer;}
.btn_confirm:disabled {opacity: 0.5; background-color: rgb(233, 233, 233); cursor: not-allowed; color: rgb(65, 65, 65); transition: 0s;}

/* 슬라이드 */
.mySwiper {width: 84%;}
.swiper-wrapper {}
.swiper-slide img {width: 100%;}

@media screen and (max-width: 600px){
    .sel_box .txt {font-size: 200%;}
    .btn_category {font-size: 150%;}
    .sel_cat {font-size: 200%;}
    .label_box label {font-size: 150%;}
    .popup .txt_01 {font-size: 230%;}

    .btn_confirm {padding: 0 7%; font-size: 195%;}
}
@media screen and (max-width: 480px){
    .sel_box .txt {font-size: 170%;}
    .btn_category {font-size: 135%;}
    .sel_cat {font-size: 180%; padding-left: 30px}
    .sel_cat::before {width: 20px; height: 20px;}
    .label_box {gap: 5px;}
    .label_box label {font-size: 115%; word-break: keep-all; vertical-align: middle; display: flex; align-items: center; justify-content: center; border-radius: 5px;}

    .timer_box {font-size: 135%;}

    .popup {padding-top: 3%;}
    .popup .txt_01 {font-size: 170%;}
    .form .inner .count_box {font-size: 1rem; margin: 0 auto 3%;}
    .form .section03 select {font-size: 110%; background-size: 0.7rem;}

    .popup-sub .txt,
    .popup:not(.popup-sub) .txt_01 {font-size: 200%;}
    .popup-sub .sel_cat {font-size: 180%;}
    .popup-sub .label_box label {font-size: 160%;}
    .popup-sub .label_box label + label {margin-top: 2%;}

    .sel_box .category_box {gap: 3px;}
    .popup-sub .question_box {padding: 4.6% 5.2% 8.1%;}
    .db_box .input_row {margin-bottom: 3%;}
    .count {font-size: 150%;}
    .db_box .user_info input,
    .db_box select.q_select {padding: 4% 5%; font-size: 95%; border-radius: 3px;}
    .db_box select.q_select {padding: 1.5% 1.75%; font-size: 90%;}
    .form .result {margin-bottom: 3%;}
    #result-name {font-size: 100%;}

    .form .submit {width: 75%;}

    .page-sub .label_box {gap: 6px;}
    .page-sub .question_box {padding: 4.6% 8.2% 7.1%;}

    .btn_confirm {padding: 0 13%; font-size: 185%; margin-top: 4%; border-radius: 6px;}
}

@media screen and (max-width: 390px){
    .form .inner .count_box {padding: 1% 7%; font-size: 0.9rem;}
    .form .section03 {padding: 0 5%;}
    .form .section03 select {font-size: 100%;}

    .sel_cat {font-size: 150%;}
    .popup-sub .txt,
    .popup:not(.popup-sub) .txt_01 {font-size: 180%;}
    .btn_category,
    .label_box label {font-size: 105%;}
}
</style>
<!-- include -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<!-- include -->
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
            <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
        </ol>
    </div>
</div>
<div id="wrap">
    <div class="form">
		<form id="form-1" method="POST" accept-charset="utf-8"> 

        <div class="container">
            <div class="img-area">
                <div class="timer_con"><span class="timer_box">특가 혜택 <strong>종료까지 <span id="timer"></span></strong></span></div>
            </div>
            <div class="img-area main_01">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.png">
            </div>
            <div class="img-area main_02">
                <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png">
            </div>

            <!-- Swiper -->
            <div class="swiper mySwiper">
                <div class="swiper-wrapper">
                    <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_01.png"></div>
                    <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_02.png"></div>
                    <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_03.png"></div>
                    <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_04.png"></div>
                    <div class="swiper-slide"><img src="//static.resta.co.kr/event/v_${eventSeq}/slide_05.png"></div>
                </div>
            </div>

            <section class="section section01" id="page-1">
                <div class="sel_box">
                    <div class="txt"><strong>희망하는 시술</strong>을 선택해주세요</div>
                    <div class="category_box">
                        <label class="btn_category btn_01"><input type="checkbox" name="tadd1[]" data-value="01" value="리프팅">리프팅</label>
                        <label class="btn_category btn_02"><input type="checkbox" name="tadd1[]" data-value="02" value="보톡스">보톡스</label>
                        <label class="btn_category btn_03"><input type="checkbox" name="tadd1[]" data-value="03" value="필러/윤곽">필러/윤곽</label>
                        <label class="btn_category btn_04"><input type="checkbox" name="tadd1[]" data-value="04" value="스킨부스터">스킨부스터</label>
                        <label class="btn_category btn_05"><input type="checkbox" name="tadd1[]" data-value="05" value="보습/색소">보습/색소</label>
                        <label class="btn_category btn_06"><input type="checkbox" name="tadd1[]" data-value="06" value="제모">제모</label>
                    </div>
                    <!-- <div class="next_btn" onclick="pageFun()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_off_01.png"></div> -->
                </div>

                <div class="popup popup-sub">
                    <div class="question_box">
                        <div class="txt"><strong>현재 고민</strong>을 선택해주세요</div>
                        <div class="q_select q_01">
                            <span class="sel_cat">- 리프팅 -</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd2[]" value="얼굴처짐" data-value="01">얼굴처짐</label>
                                <label><input type="checkbox" name="tadd2[]" value="턱선정리" data-value="02">턱선정리</label>
                                <label><input type="checkbox" name="tadd2[]" value="이중턱" data-value="03">이중턱</label>
                                <label><input type="checkbox" name="tadd2[]" value="탄력" data-value="04">탄력</label>
                            </div>
                            <button type="button" class="btn_confirm">확인</button>
                        </div>
                        <div class="q_select q_02">
                            <span class="sel_cat">- 보톡스 -</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd2[]" value="얼굴주름" data-value="05">얼굴주름</label>
                                <label><input type="checkbox" name="tadd2[]" value="모공" data-value="06">모공</label>
                                <label><input type="checkbox" name="tadd2[]" value="피부탄력" data-value="07">피부탄력</label>
                                <label><input type="checkbox" name="tadd2[]" value="근육축소(바디&페이스)" data-value="08">근육축소 (바디&페이스)</label>
                            </div>
                            <button type="button" class="btn_confirm">확인</button>
                        </div>
                        <div class="q_select q_03">
                            <span class="sel_cat">- 필러/윤곽 -</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd2[]" value="얼굴볼륨" data-value="09">얼굴볼륨</label>
                                <label><input type="checkbox" name="tadd2[]" value="라인보정" data-value="10">라인보정</label>
                                <label><input type="checkbox" name="tadd2[]" value="윤곽정리" data-value="11">윤곽정리</label>
                            </div>
                            <button type="button" class="btn_confirm">확인</button>
                        </div>
                        <div class="q_select q_04">
                            <span class="sel_cat">- 스킨부스터 -</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd2[]" value="수분보충" data-value="13">수분보충</label>
                                <label><input type="checkbox" name="tadd2[]" value="피부결개선" data-value="14">피부결개선</label>
                                <label><input type="checkbox" name="tadd2[]" value="잔주름" data-value="15">잔주름</label>
                                <label><input type="checkbox" name="tadd2[]" value="모공" data-value="16">모공</label>
                                <label><input type="checkbox" name="tadd2[]" value="안색" data-value="17">안색</label>
                            </div>
                            <button type="button" class="btn_confirm">확인</button>
                        </div>
                        <div class="q_select q_05">
                            <span class="sel_cat">- 보습/색소 -</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd2[]" value="잡티" data-value="18">잡티</label>
                                <label><input type="checkbox" name="tadd2[]" value="색소침착" data-value="19">색소침착</label>
                                <label><input type="checkbox" name="tadd2[]" value="피부톤" data-value="20">피부톤</label>
                                <label><input type="checkbox" name="tadd2[]" value="민감피부" data-value="21">민감피부</label>
                            </div>
                            <button type="button" class="btn_confirm">확인</button>
                        </div>
                        <div class="q_select q_06">
                            <span class="sel_cat">- 제모 -</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd2[]" value="페이스" data-value="22">페이스</label>
                                <label><input type="checkbox" name="tadd2[]" value="겨드랑이" data-value="23">겨드랑이</label>
                                <label><input type="checkbox" name="tadd2[]" value="인중" data-value="24">인중</label>
                                <label><input type="checkbox" name="tadd2[]" value="팔,다리" data-value="25">팔,다리</label>
                                <label><input type="checkbox" name="tadd2[]" value="브라질리언" data-value="26">브라질리언</label>
                            </div>
                            <button type="button" class="btn_confirm">확인</button>
                        </div>
                    </div>
                </div>

                <div class="page-sub">
                    <div class="question_box">
                        <div class="q_select q_01">
                            <span class="sel_cat">리프팅</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd3[]" value="인모드FX 1부위 29,000원" data-value="01">인모드FX 1부위 <br /><strong>29,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="슈링크유니버스 100샷 29,000원" data-value="02">슈링크유니버스 100샷 <br /><strong>29,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="올리지오X 100샷 129,000원" data-value="03">올리지오X 100샷 <br /><strong>129,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="울쎄라 100샷 249,000원" data-value="04">울쎄라 100샷 <br /><strong>249,000원</strong></label>
                            </div>
                        </div>
                        <div class="q_select q_02">
                            <span class="sel_cat">보톡스</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd3[]" value="국산 주름보톡스 1부위 9,900원" data-value="05">국산 주름보톡스 1부위 <br /><strong>9,900원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="국산 사각턱보톡스 15,000원" data-value="06">국산 사각턱보톡스 <br /><strong>15,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="국산 얼굴전체 스킨보톡스 99,000원" data-value="07">국산 얼굴전체 스킨보톡스 <br /><strong>99,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="국산 바디보톡스 61,000원" data-value="08">국산 바디보톡스 <br /><strong>61,000원</strong></label>
                            </div>
                        </div>
                        <div class="q_select q_03">
                            <span class="sel_cat">필러/윤곽</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd3[]" value="프리미엄 윤곽주사 1부위 9,900원" data-value="09">프리미엄 윤곽주사 1부위 <br /><strong>9,900원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="턱끝필러 1cc 59,000원" data-value="10">턱끝필러 1cc <br /><strong>59,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="페이스필러 1cc 79,000원" data-value="11">페이스필러 1cc <br /><strong>79,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="입술필러 1cc 89,000원" data-value="12">입술필러 1cc <br /><strong>89,000원</strong></label>
                            </div>
                        </div>
                        <div class="q_select q_04">
                            <span class="sel_cat">스킨부스터</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd3[]" value="물광주사 1cc 9,900원" data-value="13">물광주사 1cc <br /><strong>9,900원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="엑소좀 1cc + MTS 49,000원" data-value="14">엑소좀 1cc + MTS <br /><strong>49,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="쥬베룩 스킨부스터 159,000원" data-value="15">쥬베룩 스킨부스터 2cc <br /><strong>159,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="리쥬란힐러 2cc 179,000원" data-value="16">리쥬란힐러 2cc <br /><strong>179,000원</strong></label>
                            </div>
                        </div>
                        <div class="q_select q_05">
                            <span class="sel_cat">보습/색소</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd3[]" value="아쿠아필 9,900원" data-value="17">아쿠아필 <br /><strong>9,900원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="LDM 물방울리프팅 39,000원" data-value="18">LDM 물방울리프팅 <br /><strong>39,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="피코토닝 + 진정팩 1회 25,000원" data-value="19">피코토닝 + 진정팩 1회 <br /><strong>25,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="피코프락셀 나비존 1회 39,000원" data-value="20">피코프락셀 나비존 1회 <br /><strong>39,000원</strong></label>
                            </div>
                        </div>
                        <div class="q_select q_06">
                            <span class="sel_cat">제모</span>
                            <div class="label_box">
                                <label><input type="checkbox" name="tadd3[]" value="여성 겨드랑이 1회 4,900원" data-value="21">여성 겨드랑이 1회 <br /><strong>4,900원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="남성 인중 + 턱 1회 19,000원" data-value="22">남성 인중 + 턱 1회 <br /><strong>19,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="여성 인중 5회 29,000원" data-value="23">여성 인중 5회 <br /><strong>29,000원</strong></label>
                                <label><input type="checkbox" name="tadd3[]" value="여성 브라질리언 1회 49,000원" data-value="24">여성 브라질리언 1회 <br /><strong>49,000원</strong></label>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <div class="page_overlay"></div>
            <div class="popup popup-db">
                <div class="txt_01">선택한 이벤트</div>
                    <div class="label_box">
                        <label><input type="checkbox">프리미엄 윤곽주사 1부위<br />9,900원</label>
                    </div>
                     <div class="db_box">
                        <span class="legend">희망 지점 선택</span>
                        <select class="q_select" name="tadd4" required>
                            <option value="">희망 지점 선택</option>
                            <option name="" value="광명 본점">광명 본점</option>
                            <option name="" value="천호점">천호점</option>
                            <option name="" value="연신내점">연신내점</option>
                            <option name="" value="부천점">부천점</option>
                            <option name="" value="남양주 다산점">남양주 다산점</option>
                            <option name="" value="일산점">일산점</option>
                        </select>
                    </div>
                    <div class="db_box">
                        <div class="input_row">
                            <div class="user_info name">
                                <span class="title">성함</span>
                                <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="성함을 입력해 주세요">
                            </div>
                            <div class="user_info phone">
                                <span class="title">연락처</span>
                                <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해 주세요">
                            </div>
                        </div>
                    </div>

                <!-- <div class="img-area result">
                    <span id="result-name"></span>&nbsp;님의&nbsp;<strong>예상 비용</strong>은&nbsp;<span class="empty"></span>&nbsp;입니다.
                    <script>$('input[name="name"]').keyup(function(){$("#result-name").text($('input[name="name"]').val());});</script>
                    <span id="cursor"></span>
                </div> -->

                <div class="agBox">
                    <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용 동의</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                </div>

                <div class="submit"><input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" /></div>

                <div class="description">
                    <div class="ad_txt">안심하세요! 본원에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일까지")?></p>
                    <span>대상 : ${resVo.target}</span>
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

    <div class="img-area fixed db_btn" onclick="pageFun()"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_01.png"></div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function() {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();

        // 상단 타이머
        var display = document.querySelector('#timer');
        var timer =  7 * 60 * 60 * 1000 + 2 * 60 * 1000 + 36 * 1000; // 07:02:36을 밀리초로 변환

        startTimer(timer, display);
	});

    // 타이머 함수
    function startTimer(duration, display) {
        var start = Date.now();
        var end = start + duration;

        var timerInterval = setInterval(function () {
        var remaining = end - Date.now();
        if (remaining <= 0) {
            clearInterval(timerInterval);
            display.textContent = '00:00:00'; // 초가 끝난 후 텍스트
            return;
        }

        var hours = Math.floor((remaining % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
        var minutes = Math.floor((remaining % (1000 * 60 * 60)) / (1000 * 60));
        var seconds = Math.floor((remaining % (1000 * 60)) / 1000);
        var milliseconds = Math.floor(remaining % 1000 / 10);

        hours = hours < 10 ? "0" + hours : hours;
        minutes = minutes < 10 ? "0" + minutes : minutes;
        seconds = seconds < 10 ? "0" + seconds : seconds;
        milliseconds = milliseconds < 10 ? "0" + milliseconds : milliseconds;

        display.textContent = hours + " : " + minutes + " : " + seconds;
        }, 1);
    }

    // 슬라이드
    var swiper = new Swiper(".mySwiper", {
        spaceBetween: 10,
        centeredSlides: true,
        autoplay: {
            delay: 2500,
            disableOnInteraction: false,
        },
        loop :true,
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

    $('div.question_box').hide(); // 처음에 모두 숨기기
    $('div.q_select').hide();

    var index;

    $('.btn_category').on('click', function () {
        index = $(this).index(); // 클릭한 버튼의 인덱스 가져오기
        
        $('.btn_category').removeClass('active'); // 모든 버튼에서 active 제거
        $(this).addClass('active'); // 현재 클릭한 버튼에만 active 추가
        
        $('.popup-sub').show();
        $('.page_overlay').show();
        $('.popup-sub .question_box').show();
        $('.popup-sub div.q_select').hide(); // 모든 q_select 숨기기
        $('.popup-sub div.q_select').eq(index).show(); // 해당 인덱스만 보이기
        
        const $add2Inputs = $('.page-sub .q_select').eq(index).find('input[name="tadd3[]"]');
        const hasSelected = $add2Inputs.is(':checked');
        
        const $add1Labels = $('.popup-sub .q_select').eq(index).find('label');
        
        if (hasSelected) {
            // 🔹 유지: 체크된 항목만 스타일 적용
            $add1Labels.each(function () {
                const $input = $(this).find('input');
                if ($input.is(':checked')) {
                    $(this).css({ borderColor: '#177CF0', color: '#177CF0', fontWeight: 700, backgroundColor: "#DAF0FF" });
                } else {
                    $(this).css({ borderColor: '#E9E9E9', color: '#414141', fontWeight: 400, backgroundColor: "#F8F8F8" });
                }
            });
        $('.page-sub').show();
        $('.page-sub div.q_select').hide(); // 모든 q_select 숨기기
        $('.page-sub div.q_select').eq(index).show(); // 해당 인덱스만 보이기
        
    } else {
            $('.popup-sub .q_select').eq(index).find('.btn_confirm').prop('disabled', true);
            // 🔸 리셋: 모든 스타일 초기화
            $add1Labels.each(function () {
                const $input = $(this).find('input');
                $input.prop('checked', false); // 체크 해제
            });
            $add1Labels.css({ borderColor: '#E9E9E9', color: '#414141', fontWeight: 400, backgroundColor: "#F8F8F8" });

            
            $('.page-sub').hide(); // 모든 q_select 숨기기
            $('.page-sub div.question_box').hide(); // 모든 q_select 숨기기
            $('.page-sub div.q_select').hide(); // 모든 q_select 숨기기
        }
    });

    // db-btn 클릭시 db단 이동
    $('.btn_confirm').on('click',function(){
        const formOffset = $('#wrap').height();

        $('html, body').animate({
            scrollTop: formOffset
        }, 500); // 500ms 동안 스크롤 이동
    })
    
    $('.btn_confirm').on('click', function () {
        const $qSelect = $(this).closest('.q_select'); // 현재 버튼이 속한 q_select
        const $checked = $qSelect.find('input[type="checkbox"]:checked');

        if ($checked.length === 0) {
            alert('하나 이상 선택해주세요.');
            return; // 아래 코드 실행 안 하고 종료
        }

        $('.page_overlay').hide();
        $('.popup').hide();

        $('.page-sub').show();
        $('.page-sub .question_box').show();
        $('.page-sub div.q_select').hide(); // 모든 q_select 숨기기
        $('.page-sub div.q_select').eq(index).show(); // 해당 인덱스만 보이기
    });

    let checkedValues1 = [];
    let checkedValues2 = [];
    let checkedValues3 = [];

    const checkedIndexes1 = [];
    const checkedIndexes2 = [];
    const checkedIndexes3 = [];

    $('.popup-sub input[name="tadd2[]"]').on('change', function(){
        checkedValues2 = []; // 매번 초기화

        // add3에서 체크된 index만 기준으로 add2 수집
        $('.page-sub .q_select').each(function (i) {
            const isSelected = $(this).find('input[name="tadd3[]"]').is(':checked');
            if (isSelected) {
                const relatedAdd2 = $('.popup-sub .q_select').eq(i).find('input[name="tadd2[]"]:checked');
                relatedAdd2.each(function () {
                    checkedValues2.push($(this).val());
                });
            }
        });

        // 현재 상태에 따라 해당 이미지를 ON/OFF 상태로 변경
        var selectedImg = $(this).parent();
        if ($(this).prop('checked')) {
            // 체크된 경우 -> 이미지 ON
            selectedImg.css({borderColor: '#177CF0', color: '#177CF0', fontWeight: 700, backgroundColor: "#DAF0FF"});
            // selectedImg.attr('src', selectedImg.attr('src').replace('_off', '_on'));

        } else {
            // 체크 해제된 경우 -> 이미지 OFF
            selectedImg.css({borderColor: '#E9E9E9', color: '#414141', fontWeight: 400, backgroundColor: "#F8F8F8"});
            // selectedImg.attr('src', selectedImg.attr('src').replace('_on', '_off'));
        }
            // 해당 q_select에서 체크된 항목 개수 확인하여 버튼 활성/비활성 처리
            const $qSelect = $(this).closest('.q_select');
            const hasChecked = $qSelect.find('input[name="tadd2[]"]:checked').length > 0;
            const $btnConfirm = $qSelect.find('.btn_confirm');
            $btnConfirm.prop('disabled', !hasChecked); // 체크된 게 없으면 비활성화
    });

    $('.page-sub input[name="tadd3[]"]').on('change', function (event) {
        const selectedIndexes = new Set(); // 중복 제거를 위한 Set

        $('.page-sub input[name="tadd3[]"]:checked').each(function () {
            const index = $('.page-sub .q_select').index($(this).closest('.q_select'));
            if (index !== -1) {
                selectedIndexes.add(index);
            }
        });

        const uniqueIndexes = Array.from(selectedIndexes);
        // console.log('중복 없는 선택된 인덱스 목록:', uniqueIndexes);

        const $this = $(this);
        const val = $this.val();
        const $dbBtn = $('.img-area.fixed.db_btn');

        // 선택된 값들 수집
        checkedValues3 = $('.page-sub input[name="tadd3[]"]:checked').map(function () {
            return $(this).val();
        }).get();

        const count = checkedValues3.length;

        // 카운트 표시
        if ($dbBtn.find('.count').length) {
            $dbBtn.find('.count').text(count);
        } else {
            $dbBtn.append('<span class="count">' + count + '</span>');
        }

        if (count > 5) {
            alert("최대 5개까지 선택할 수 있습니다.");
            event.preventDefault();
            $this.prop('checked', false);

            const selectedImg = $this.parent();
            selectedImg.css({ borderColor: '#E9E9E9', color: '#414141', fontWeight: 400 });

            const newCount = $('.page-sub input[name="tadd3[]"]:checked').length;
            if (newCount > 0) {
                $dbBtn.find('.count').text(newCount);
            } else {
                $dbBtn.find('.count').remove();
            }
            return;
        }

        // ✅ add1, add2 관련 값 초기화
        checkedValues1 = [];
        checkedValues2 = [];

        // ✅ add1 수집: uniqueIndexes 기준으로 체크된 것만
        uniqueIndexes.forEach((i) => {
            const label = $('.category_box label').eq(i); // label 기준 접근
            const input = label.find('input[name="tadd1[]"]');
            
            const val = input.val();
            if (!checkedValues1.includes(val)) {
                checkedValues1.push(val);
            }
            // console.log(checkedValues1)
        });

        // ✅ add2 수집: 기존대로 유지
        $('.page-sub .q_select').each(function (i) {
            if ($(this).find('input[name="tadd3[]"]').is(':checked')) {
                const correspondingAdd2 = $('.popup-sub .q_select').eq(i).find('input[name="tadd2[]"]:checked');
                correspondingAdd2.each(function () {
                    checkedValues2.push($(this).val());
                });
            }
        });

         // 현재 상태에 따라 해당 이미지를 ON/OFF 상태로 변경
        var selectedImg = $(this).parent();

        if ($(this).prop('checked')) {
            // 체크된 경우 -> 이미지 ON
            selectedImg.css({borderColor: '#177CF0', color: '#177CF0', fontWeight: 700});
            // selectedImg.attr('src', selectedImg.attr('src').replace('_off', '_on'));
            displayChecked(name);
        } else {
            // 체크 해제된 경우 -> 이미지 OFF
            selectedImg.css({borderColor: '#E9E9E9', color: '#414141', fontWeight: 400});
            // selectedImg.attr('src', selectedImg.attr('src').replace('_on', '_off'));
            displayChecked(name);
        }
    });

    // 초기화 함수가 필요하면 별도 정의 (선택사항)
    function displayChecked(name) {
        // 현재 체크된 항목 수를 표시하거나 초기 렌더링용으로 사용 가능
        checkedValues3 = $('.page-sub input[name="tadd3[]"]:checked').map(function () {
            return $(this).val();
        }).get();

        const count = checkedValues3.length;
        const $dbBtn = $('.img-area.fixed.db_btn');
        if (count > 0) {
            if ($dbBtn.find('.count').length) {
                $dbBtn.find('.count').text(count);
            } else {
                $dbBtn.append('<span class="count">' + count + '</span>');
            }
        }
    }

    $('.page_overlay').on('click', function(){
        $(this).hide();
        $('.popup').hide();
    })

    // checkbox 3개까지 선택
    function count_check(obj) {
        // 선택된 값 배열 가져오기 (여기서 다시 업데이트)
        let selectedValues = obj.map(function() {
            return $(this).data('value'); // data-value 속성 가져오기
        }).get(); // jQuery 객체 → 배열 변환

        let selectedRealValues = selectedValues.map(function (val) {
            return $('.page-sub input[name="tadd3[]"][data-value="' + val + '"]').val();
        });

        // 타겟 영역 초기화 (중복 방지)
        let $popupLabelBox = $('.popup.popup-db .label_box');
        $popupLabelBox.empty();

        // 각 값들을 원하는 형식으로 추가
        selectedRealValues.forEach(function (val) {
            // <br />로 구분된 줄 나누기 (텍스트 + 가격 분리)
            const parts = val.split(/(\d{1,3}(,\d{3})*원)/); // 숫자+원 기준으로 분리
            let labelText = parts[0].trim();
            let priceText = parts[1]?.trim() ?? '';

            // if (labelText.includes('+')) {
            //     labelText = labelText.replace(/\s*\+\s*/, '<br />+');
            // }

            $popupLabelBox.append(
                '<label style="flex-direction: row; column-gap: 5px">' +
                    '<input type="checkbox">' +
                    labelText + '<strong>' + priceText + '</strong>' +
                '</label>'
            );
        });
    }

    // 페이지 이동 함수
    function pageFun() {
        let checkedInputs = $('.page-sub input[name="tadd3[]"]:checked'); // 체크된 요소들
        let chkCnt = checkedInputs.length; // 선택된 개수 가져오기
        if(chkCnt == 0){
            alert('시술 항목을 선택해주세요');
            return false;
        } else {
            $('.popup:not(.popup-sub), .page_overlay').delay(200).fadeIn();
            count_check(checkedInputs);
        }
    }

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		if (!checkedValues1.length >= 1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = checkedValues1;
		}

		if (!checkedValues2.length >= 1) {
			alert("설문2 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add2']").value = checkedValues2;
		}

		if (!checkedValues3.length >= 1) {
			alert("설문3 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add3']").value = checkedValues3;
		}
		
		let selectedRadio4 = procForm.querySelector(`select[name="tadd4"]`);
		if (!selectedRadio4) {
			alert("희망 지점을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add4']").value = selectedRadio4.value;
		}
		
		/*
		let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`).value;
		procForm.querySelector("input[name='add2']").value = selectedRadio2;
		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
		procForm.querySelector("input[name='add3']").value = selectedRadio3;
		*/
		
		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			,'add3': '설문3'
			,'add4': '희망 지점'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>
