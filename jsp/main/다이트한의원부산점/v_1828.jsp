<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
/* @import url(../../common_new.css); */
@font-face {
font-family: 'Pretendard-Regular';
src: url('https://fastly.jsdelivr.net/gh/Project-Noonnu/noonfonts_2107@1.1/Pretendard-Regular.woff') format('woff');
font-weight: 400;
font-style: normal;
}

:root {
    --form-font-size: 2.5em;
    --common-padding: 4em;

    --color-blue: #313af9;
    --color-purple: #6a28ff;
    --color-yellow: #fce605;
}
* {box-sizing: border-box; font-family:'Pretendard-Regular', sans-serif;}
body {background: #F9F9F9; font-size: 10px;}
#wrap {font-family: 'Pretendard-Regular'; box-shadow: 0 3px 6px 0 rgba(0, 0, 0, 0.1), 0 1px 3px 0 rgba(0, 0, 0, 0.08); overflow: hidden;}

/* 신청자 수 CSS */
.remaining-box {display: flex; align-items: center; justify-content: center; gap: 1em; width: 90%; margin: 0 auto; padding: 2.7em 0; text-align: center; border-radius: 1.2em; color: #fff; background-color: #000;
margin-top: 4em;}
.remaining-box .remaining-box-inner {font-size: 2.9em; font-weight: 500; line-height: 1; display: flex ; align-items: center; background: url(//static.resta.co.kr/event/v_1350/icon_01.png) no-repeat center; background-size: 20px 20px; background-position: left; padding-left: 1em;}
#eventCnt {color:var(--color-yellow);}

.question_container {position: absolute; top: 30%; left: 50%; transform: translateX(-50%); padding: 5% 0; width: 85.5%;}
.question_container img{width: 100%;}
.question_container .question_box .q_select label{position: absolute; width: 20%; }
.question_container .question_box .q_select label:nth-child(1){left: 9%; top: 23%;}
.question_container .question_box .q_select label:nth-child(2){left: 9%; top: 43%; transform: translateY(-50%);}
.question_container .question_box .q_select label:nth-child(3){left: 9%; bottom: 37%;}
.question_container .question_box .q_select label:nth-child(4){right: 8%; top: 30%;}
.question_container .question_box .q_select label:nth-child(5){right: 8%; bottom: 46%;}

.monitor{margin: 0 auto; width: 40%;}

.grid_box{margin: 2% auto; width: 85.5%; display: grid; grid-template-columns: repeat(2, 1fr); gap: 5%; box-sizing: border-box;}
.grid_box .question_box{margin-bottom: 3%; text-align: center;}
.grid_box .question_box:first-child{grid-row: 1/2; grid-column: 1/3;}
.grid_box .question_box img{width: 100%;}
.grid_box .question_box .question{margin-bottom: 3%;}
.grid_box .question_box .q_select{display: flex; flex-wrap: wrap; align-items: center; justify-content: center;}
.grid_box .question_box .q_select label{padding: 0 2%; font-size: 30px;}
.grid_box .question_box .inp{margin-top: 10%; padding: 4%; height: auto; text-align: center; font-size: 20px; border-bottom: 1px solid #111;}

.form {}
.form .formContents{ padding: 3em;}
.form .agBox{width: 100%; margin: 1rem auto; text-align: left; font-size: 2em; color: #000; font-weight: 300;}
.form label {display: grid;grid-template-columns: 14em 1fr;align-items: center;}
.form .q_select label {
    padding: 1.5em;
    position: relative;
    display: block;
    border: 0.2em solid #ddd;
    border-radius: 1.4em;
    background-color: #fafafa;
}
.form .q_select label:has(.blind:checked) {
    border-color: var(--color-yellow);
    background-color: var(--color-yellow);
}
.form input[type="checkbox"], .form input[type="radio"] {top: 0; left: 0;}

.form .input_row span:not(.mark) {display: block;line-height: 1.1; font-size: calc(var(--form-font-size) + 0.2em); font-weight: 700;color: #000;}
.form .input_box {margin-bottom: 3em;}
.form .input_box .input_row:not(:last-child) {margin-bottom: 1.5em;}
.form .input_box .input_row.age3 {display: flex; flex-direction: column;}
.form .input_box .input_row.age3 .title {font-size: 3.4em; padding-bottom: 0.7em;}
.form .agBox label {display: inline-flex; }

.form .input_box .sel-item span {    display: block;
    text-align: center;
    font-size: 3em;
    font-weight: 400;
    color: #000;}
.form .agBox label:nth-child(1) {margin-bottom: 7px; padding-bottom: 7px;width: 100%;border-bottom: 1px solid #999;}
.form .agBox label:nth-of-type(2) {margin-bottom: 1%;}
.form .agBox a { font-weight: bold; letter-spacing: -0.5px;}
.form .agreement, .form .mkt_agreement{width: 100%; font-size: 1.8em;}
.form .mkt_agreement h3 {font-size: 80%;}
.form input[type="radio"] + span:before{border-radius: 0;}
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before{border: 2px solid #d9d9d9;
    text-align: center;
    transform: translateY(-50%);}

/* 이름 출력 */
.txtPrintBox{position:relative; text-align: center;}
.txtPrintBox #result{position:absolute; top:30%; left:12%; width:16%; overflow:hidden; font-size:150%; font-weight:600;}
.txtPrintBox .namePrint{width:100%;}

/* 커서 */
.cursor_box{position: relative;}
.cursor_box::after{position: absolute; top: 43%; right: 15%; transform: translateY(-50%); display: block; content: ''; width: 2px; height: 31px; background-color: #111; animation: blink-effect 1s step-end infinite;}

.form .description {width: 100%; padding: 1.1em 0;}
.description { display: flex; gap: 1.3em; align-items: center; justify-content: center; font-size: 1.5em; font-weight: 500; color: #767676; width: 100%; border-bottom: 0.1em solid #fbfbfb; background-color: #efefef;}
.form .description p,
.form .description span {font-size: 1em; margin: 0; font-weight: normal;}

.result_box {margin-top: -1px;}
.result_box #result { position: absolute; left: 9%; bottom: 27%; font-size: 2rem;}

/* 공통 */
.age-box {display: none;}
.age-box.active {display: block;}
.age-box-bottom {display: none;}
.age-box-bottom.active {display: block;}

.age-box.age4 .video_box {position: relative; margin-bottom: 3rem;}
.age2 .img-area.poster_04 {margin-top: 1.6rem; padding: 0 7.4rem;}
.age2 .question_box {margin: 2.3rem 0 6.4rem;}
.age2 label + label {margin-top: 2.3rem;}

/* 슬라이드 영역 */
.slide_container {height: 50%;overflow: hidden;margin-left: 5%;}

.age4 .question_box {padding: 4% 10%;text-align: center;}
.age4 .question_box .q_select {display: grid;grid-template-columns: repeat(2, 1fr);gap: 1.8rem;margin-top: 3.5rem;margin-bottom: 4rem;;}
.age4 .question_box img{width: 100%;}

.input_row {display: grid; grid-template-columns: 14em 1fr; align-items: center;}
.input_row + .input_row {margin-top: 1.4rem;}
.input_box .title {margin-bottom: 0.4em;font-size: var(--form-font-size);font-weight: 700;color: #000;}
.mark {color: var(--color-yellow);}

/* 하단 비디오 배경 */
.video-box {position: relative;}
.video-cover-img {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
}

.formContents .inp {
    display: block;
    padding: 1em 0.8em;
    text-align: left;
    font-size: var(--form-font-size);
    border: 0.09em solid #ddd;
    border-radius: 0.6em;
    background-color: #fafafa;
}
.input_row.age3 .q_select {display: grid ; grid-template-columns: repeat(2, 1fr); gap: 1.2em; width: 100%; padding-bottom: 2em;}
.input_row.age3 .q_select img {margin-right: 0.3rem;width: 16%;}

.q_select_box {
    padding: 2.4em 2.8em; border: 0.2em solid #ddd; border-radius: 1.4em; background-color: #fafafa;
}
select.q_select {border: none; font-size: var(--form-font-size); text-align: left; width: 100%; background: #fafafa;}
.form .formContents .submit_box {display: flex; gap: 1%;} 
.form .submit {width: 100%; padding-bottom: 4em;}
.submit input {
    color: #000;
    background-color: var(--color-yellow);
}
.form .submit input[type="submit"] {
    padding: 0.8em;
    width: 100%;
    font-size: 3.3em;
    font-weight: 800;
    border: none;
    border-radius: 0.5em;
}
/* age-box num-box */
.num-box {display: block;
    position: absolute;
    left: auto;
    right: 4%;
    bottom: 4%;
    padding: 0.3em 0;
    width: 4em;
    font-size: 2em;
    border-radius: 9999px;
    color: #fff;
    background-color: rgba(0, 0, 0, 0.7);
    text-align: center;
}

/* 하단 age-bottom 영역 */
.age-container {
    /* padding: 3em 2.5em; */
    border-top: 1.7em solid #efefef;
}
.age-container .desc {
    margin-bottom: 0.5em;
    font-size: 3.2em;
    font-weight: 700;
}

/* 신청자현황 영역 */
.container_bottom {padding: 0 5%;}
.subscribe .content {font-size: 2.2em; display: flex; gap: 2%; justify-content: space-between; border-bottom: none; padding: 2% 5%;}
.subscribe .content div {letter-spacing: -1px; color: #333;}
.subscribe .content .time {color: #1975ff;}
.count_txt {position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); font-size: 3.5rem; width: max-content; color: #333; font-weight: 600;}
.line {position: relative;}
.line::after {display: inline-block; content: ''; width: 100%; height: 1.2rem; background: #84fff2; position: absolute; bottom: 0; left: 50%; transform: translateX(-50%); z-index: -1;}
.subscribe .btn_moreSubscribe {background: #fff; border: 1px solid #ddd; color: #333; font-size: 2rem; padding: 1.5rem 0;
background: url("//static.resta.co.kr/event/v_${eventSeq}/icon_01.png") no-repeat; background-position: left; background-position: center;
background-position-x: 35%; background-size: 2.5%;}


/* 동의 체크박스 */
.form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {width: 14px; height: 14px;}

#banner_slide {
    /* padding: 4em 0 0; */
    background-color: #fff;
    border-radius: 3px;
    padding: 3.5em 0;
}
#banner_slide .swiper-slide {
    display: block;
    width: 100%;
    border-radius: 2em;
}
#banner_slide .swiper-slide.active .img-box {
    border-color: #1975ff;
}
#banner_slide .slide-num {
    --circle-size: 3.9em;
    width: var(--circle-size);
    height: var(--circle-size);
    position: absolute;
    top: 1em;
    left: 1em;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 9999px;
    background-color: rgba(18, 74, 179, 0.5);
}
#banner_slide .slide-num .num {
    line-height: 1;
    font-size: 1.8em;
    color: #fff;
}
#banner_slide .img-box {
    margin-bottom: 1.5em;
    display: block;
    width: 100%;
    border-radius: 2em;
    border: 0.4em solid transparent;
    overflow: hidden;
}
#banner_slide img {
    display: block;
    width: 100%;
    height: 100%;
}
#banner_slide .slide-description {
padding: 0.5em 0.5em 0.4em;
    display: block;
    width: 100%;
    font-size: 2.2em;
    font-weight: 500;
    line-height: 1.3;
    text-align: center;
    border-radius: 0.4em;
    color: #fff;
    background-color: var(--color-blue);
}

#top_slide .swiper-wrapper .swiper-slide img {width: 100%;}

/* 상단 타이머 */
.timer_box {font-size: 4.5rem; color: #fff;}
.timer_box span {position: absolute; top: 50%; transform: translateY(-50%);}
#hour {left: 52.5%;}
#minute {left: 64%;}
#second {left: 76%;}

@media screen and (max-width: 768px) {
        body {font-size: 1.25vw;}
}


@media screen and (max-width: 640px) { 
    .form input[type="checkbox"] + span:before, .form input[type="radio"] + span:before {width: 10px; height: 10px;}
    .timer_box {font-size: 2.2rem;}
    .remaining-box .remaining-box-inner {background-size: 12px 12px;}
    .form .submit input[type="image"] {width: 100%;}
    .result_box #result {font-size: 1rem;}
}
</style>

<!--플러그인 필수 css cdn 연결-->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@6.5.1/swiper-bundle.min.css">
<!--플러그인 필수 JS cdn 연결-->
<script src="https://cdn.jsdelivr.net/npm/swiper@6.5.1/swiper-bundle.min.js"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>

<div id="wrap"> 
    <div class="container">
        
        <div class="form">
            <form id="form-1" method="POST" accept-charset="utf-8">
                
                <div class="swiper">
                    <div class="swiper-container" id="banner_slide">
                        <div class="swiper-wrapper">
                            <div class="swiper-slide slide1 active">
                                <div class="slide-description">여름 대비🏖<br>남성 다이어트</div>
                            </div>
                            <div class="swiper-slide slide2">
                                <div class="slide-description">식단❌운동❌<br/>쉬운 다이어트</div>
                            </div>
                            <div class="swiper-slide slide3">

                                <div class="slide-description">술배 똥배💥<br/>삭제 시키는 법</div>
                            </div>
                            <div class="swiper-slide slide4">
                                <div class="slide-description">체중감량부터😊<br/>체질개선까지</div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="age-box age1 active">
                    <div class="img-area"> 
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/img_01.png">
                        <span class="num-box">1 / 4</span>
                    </div>
                </div>
                <div class="age-box age2">
                    <div class="img-area">
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/img_02.png">
                        <span class="num-box">2 / 4</span>
                    </div>
                </div>
                <div class="age-box age3">
                    <div class="img-area">
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/img_03.png">
                        <span class="num-box">3 / 4</span>
                    </div>
                </div>
                <div class="age-box age4">
                    <div class="img-area">
                        <img src="//static.resta.co.kr/event/v_${eventSeq}/img_04.png">
                        <span class="num-box">4 / 4</span>
                    </div>
                </div>

                <div class="remaining-box">
                    <div class="remaining-box-inner">
                        현재까지&nbsp;<span id="eventCnt">00</span>명이 신청했습니다.
                    </div>
                </div>

                <div class="formContents">
                    <div class="input_box">
                        <div class="input_row age3">
                            <span class="title">Q. 여름 전까지 <b>감량하고 싶은 부위</b>는 어디인가요? <span class="mark">*</span></span>
                            <div class="q_select">
                                <label><input class="blind" type="radio" name="tadd1" value="복부"><div class="sel-item"><span>복부</span></div></label>
                                <label><input class="blind" type="radio" name="tadd1" value="팔뚝"><div class="sel-item"><span>팔뚝</span></div></label>
                                <label><input class="blind" type="radio" name="tadd1" value="허벅지"><div class="sel-item"><span>허벅지</span></div></label>
                                <label><input class="blind" type="radio" name="tadd1" value="전신"><div class="sel-item"><span>전신</span></div></label>
                            </div>
                        </div>
                        <label class="input_row">
                            <span class="title">이름<span class="mark">*</span></span>
                            <input type="text" name="name" id="name" class="inp" required="" autocomplete="off" placeholder="이름">
                        </label>
                        <label class="input_row">
                            <span class="title">연락처<span class="mark">*</span></span>
                            <input type="tel" name="phone" id="phone" class="inp" required="" autocomplete="off" maxlength="11" placeholder="연락처">
                        </label>
                        <label class="input_row">
                            <span class="title">연령<span class="mark">*</span></span>
                            <div class="q_select_box">
                                <select class="q_select" name="tage" required>
                                    <option value="" disabled selected>연령선택</option>
                                    <option value="20">20대</option>
                                    <option value="30">30대</option>
                                    <option value="40">40대</option>
                                    <option value="50">50대</option>
                                    <option value="60">60대</option>
                                </select>
                            </div>
                        </label>
                    </div>

                    <div class="moribaba-agreements">
                        <div class="agreementContent2" id="agreementContent7"> <!-- == 머리바바 agBox, 개인정보처리방침 태그 주의!! == -->
                    </div>

                    <!-- <div class="agBox">
                        <label><input type="checkbox" id="agree_all"><span><b>전체 동의</b></span></label><br>
                        <label><input name="agBox" type="checkbox"><span>개인정보수집이용동의 (필수) </span></label><a href="#" class="btn-agreement">[자세히 보기]</a><br>
                        <label><input name="agBox_mkt" type="checkbox" value="1"><span>개인정보 제 3자 제공동의 (선택) </span></label> <a href="#" class="btn-mkt-agreement">[자세히 보기]</a><br>
                    </div>
                    <div class="agreement">
                        <h3>개인정보 수집 • 이용 동의</h3>
                        <ol>
                            <li>(주)테크랩스은(는) 아래와 같이 회원님의 개인정보를 수집ㆍ이용하기 위하여 회원님의 동의를 받고자 합니다.</li><br>
                            <li>1. 개인정보의 수집ㆍ이용 목적 : 병원 상담 신청 서비스 제공</li>
                            <li>2. 수집하는 개인정보의 항목 : 이름, 나이, 연락처</li>
                            <li>3. 개인정보의 보유ㆍ이용 기간 : 상담신청일로부터 6개월까지</li>
                        </ol>
                        <br/>
                        <h3>동의를 거부할 권리 및 거부하는 경우의 불이익</h3>
                        <ol>
                            <li>회원은 이 개인정보 수집ㆍ이용 동의를 거부할 수 있습니다. 이 동의는 의료기관 상담신청 서비스 제공에 필수적이므로 위 사항에 동의하셔야 병원 상담 신청이 가능합니다.</li>
                        </ol>
                    </div>

                    <div class="mkt_agreement">
                        <ol>
                            <li>(주)테크랩스(이하 ‘회사’)는 아래와 같이 이용자의 개인정보를 제3자에게 제공하며, 이에 대한 동의를 요청드립니다. </li>
                            <li>동의를 원하지 않으실 경우 동의하지 않으셔도 됩니다.</li>
                            <br>
                            <li>개인정보 제공 받는자 : ${resVo.agent}</li>
                            <li>수집 및 이용목적 : 시술상담 및 마케팅 안내를 위한 활용</li>
                            <li>수집항목 : 이름,나이,연락처 상담신청하는 시술</li>
                            <li>보유및 이용기간 : 6개월</li>
                        </ol><br/>
                        <h3>동의를 거부할 권리가 있다는 사실 및 동의 거부에 따른 불이익이 있는 경우에는 그 불이익의 내용</h3>
                        <ol>
                            <li>회원은 이 개인정보 마케팅 수신 동의를 거부할 수 있습니다.</li>
                            <li>하지만 동의를 거부할 경우 상담에 제약이 있을 수 있습니다.</li>
                        </ol>
                    </div> -->

                    <div class="submit"><input type="submit" onclick="fnForm('form-1');" value="신청하기"></div>

                    <div class="result_box">
                        <div class="img-area">
                            <img src="//static.resta.co.kr/event/v_${eventSeq}/result.png">
                            <span id="result"></span>
                            <script>$('input[name="name"]').keyup(function(){$("#result").text($('input[name="name"]').val());});</script>
                        </div>
                    </div>
                </div>
                
                <div class="age-container">
                    <div class="desc">상세 정보</div>
                    <div class="age-box-bottom age1 active">
                        <div class="video-box">
                            <video id="location" playsinline autoplay loop muted src="//static.resta.co.kr/event/v_${eventSeq}/video_02.mp4" type="video/mp4"></video>
                            <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
                            <div class="img-area video-cover-img"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_01.png"></div>
                        </div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_02.jpg"></div>
                    </div>
                    <div class="age-box-bottom age2">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_03.gif"></div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_04.jpg"></div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_05.jpg"></div>
                    </div>
                    <div class="age-box-bottom age3">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_06.jpg"></div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_07.jpg"></div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_08.jpg"></div>
                    </div>
                    <div class="age-box-bottom age4">
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_09.jpg"></div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_10.gif"></div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_11.jpg"></div>
                        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_bottom_12.jpg"></div>
                        <div class="swiper-container bottom">
                            <divd class="swiper-wrapper">
                                <div class="swiper-slide img-area"><img src="//dpbfzmyoddjo28320440.gcdn.ntruss.com/event/v_6186/2/slide_03.jpg"></div>
                                <div class="swiper-slide img-area"><img src="//dpbfzmyoddjo28320440.gcdn.ntruss.com/event/v_6186/2/slide_01.jpg"></div>
                                <div class="swiper-slide img-area"><img src="//dpbfzmyoddjo28320440.gcdn.ntruss.com/event/v_6186/2/slide_02.jpg"></div>
                                <div class="swiper-slide img-area"><img src="//dpbfzmyoddjo28320440.gcdn.ntruss.com/event/v_6186/2/slide_03.jpg"></div>
                            </divd>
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
                <input type="hidden" id="age" 			name="age" value=""/>
                
                <input type="hidden" id="agent" 		name="agent" 		value="${resVo.agent}"/>
                <input type="hidden" id="objectItems" 	name="objectItems" 	value="${resVo.objectItems}"/>
                <input type="hidden" id="objectName" 	name="objectName" 	value="${resVo.objectName}"/>
            </form>
        </div>

        <!-- <div class="container">
            <div class="subscribe" data-limit=""></div>    
        </div> -->

    </div>
    <div class="description">
        <p id="event-period">이벤트 기간 :<?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
        <span>대상 : ${resVo.target} </span>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();

        agreementContent7(); //개인정보처리방침

		eventCount('1828');
		// getComment('1828');
	});

    // 신청현황
    // function returnComment(resultData, meoreData){
	// 	var today = new Date();   
	// 		var month = today.getMonth() + 1;
	// 		var dateNum;
	// 	$('.subscribe').each(function(idx,obj) {
	// 		var data = resultData;
			
	// 		for(v in resultData) {
	// 			var html  = '<div class="content" data-id="'+ data[v].seq +'">';
	// 				html += '	<div class="name">'+ data[v].name +' | '+ data[v].phone +'</div>';
	// 				html += '	<div class="msg">'+ data[v].memo +'</div>';
	// 				html += '	<div class="date">'+ data[v].regDate +'</div>';
	// 				html += '</div>';
				
	// 			$(obj).append(html);
	// 		}
	// 		if(meoreData > 10) {
	// 			$(obj).append('<button type="button" class="btn_moreSubscribe">댓글 더보기 &raquo;</button>');	
	// 		}
	// 	});
	// }

    // iframe 자동 높이 조절 함수 (머리바바 필수)
    function iframeAutoHeight() {
        window.parent.postMessage({
            type: 'resize',
            height: document.body.scrollHeight
        }, '*');
    }
    setTimeout(iframeAutoHeight, 800); // iframe 자동 높이 조절 함수 (머리바바 필수)
    
    window.parent.postMessage({
        type: 'resize',
        height: document.body.scrollHeight
    }, '*');

    // 이너 컨텐츠 swiper
    var mySwiper;
    function mySwiperTab4() {
        var mySwiper = new Swiper('.swiper-container.bottom', {
            autoHeight: true,
            loop: true,
            autoplay: {
                delay: 500,
            },
            speed: 3000,
            observer: true,
            observeParents: true,
        });
    }
    mySwiperTab4();

    document.addEventListener('DOMContentLoaded', function () {
        // 각 슬라이드에 클릭 이벤트 추가
        const slides = document.querySelectorAll('#banner_slide .swiper-slide');
        const ageBoxItems = document.querySelectorAll('.age-box');
        const ageBottom = document.querySelectorAll('.age-box-bottom');
        
        slides.forEach((slide, index) => {
            slide.addEventListener('click', function() {
                banner_swiper.slideTo(index)
                let slideIndex = index;
                ageBoxItems.forEach(age => age.classList.remove('active'));
                ageBottom.forEach(age => age.classList.remove('active'));
                slides.forEach(slide => slide.classList.remove('active'));
                ageBoxItems[index].classList.add('active');
                ageBottom[index].classList.add('active');
                slides[index].classList.add('active');
            });
        });

        const urlParams = new URLSearchParams(window.location.search);
        const age = urlParams.get('age');
        
        // 예시: 'age' 값에 따른 조건 처리
        if (age === '1') {
            slides.forEach(slide => slide.classList.remove('active'));
            slides[0].classList.add('active');

            ageBoxItems.forEach(age => age.classList.remove('active'));
            ageBoxItems[0].classList.add('active');

            ageBottom.forEach(age => age.classList.remove('active'));
            ageBottom[0].classList.add('active');

            banner_swiper.slideTo(0);
        }
        if (age === '2') {
            slides.forEach(slide => slide.classList.remove('active'));
            slides[1].classList.add('active');

            ageBoxItems.forEach(age => age.classList.remove('active'));
            ageBoxItems[1].classList.add('active');

            ageBottom.forEach(age => age.classList.remove('active'));
            ageBottom[1].classList.add('active');

            banner_swiper.slideTo(1);
        }
        if (age === '3') {
            slides.forEach(slide => slide.classList.remove('active'));
            slides[2].classList.add('active');

            ageBoxItems.forEach(age => age.classList.remove('active'));
            ageBoxItems[2].classList.add('active');

            ageBottom.forEach(age => age.classList.remove('active'));
            ageBottom[2].classList.add('active');

            banner_swiper.slideTo(2);
        }
        if (age === '4') {
            slides.forEach(slide => slide.classList.remove('active'));
            slides[3].classList.add('active');

            ageBoxItems.forEach(age => age.classList.remove('active'));
            ageBoxItems[3].classList.add('active');

            ageBottom.forEach(age => age.classList.remove('active'));
            ageBottom[3].classList.add('active');

            banner_swiper.slideTo(3);
        }
    });

    // slide
    const banner_swiper = new Swiper("#banner_slide", {
        slidesPerView: 3.8,
        spaceBetween: '3%',
        slideToClickedSlide: true,
        slidesOffsetBefore: 30, // 좌측 여백
        slidesOffsetAfter: 30, // 우측 여백
        breakpoints: {
            365: {
                spaceBetween: 20,
            }
        }
    });

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		/* form id로 proc */
		let procForm = document.getElementById(formId);
		
		// 라디오버튼에 대한 필수값 확인 - 체크된게 하나도 없을때 경고창
		let selectedRadio1 = procForm.querySelector('input[name="tadd1"]:checked');
		if (!selectedRadio1) {
			alert("설문1 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
		}

		let tage = procForm.querySelector('select[name="tage"]');
        if (!tage) {
            alert("나이 항목을 입력해주세요.");
            return;
        } else {
            procForm.querySelector("input[name='age']").value = tage.value;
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
			// ,'add2': '설문2'
			// ,'add3': '설문3'
			// ,'agBox': '개인정보'
		};
		
		// 전체동의, 필수, 선택 동의
		if(!$('input[name="agBox"]:checked').val()) { // this => form 2개일 경우만 필요
		    alert('개인정보 수집 및 이용에 관한 내용에 동의해주세요.');
		    $('input[name="agBox"]').focus(); // this => form 2개일 경우만 필요
		    $('input[type="submit"], input[type="image"]').prop('disabled', false);
		    return false;
		}else if ($('input[name="agBox"]:checked').val() && !$('input[name="mktchk2_val"]:checked').val()) {
		    alert("개인정보 제 3자 제공에 동의해주셔야 이벤트 신청이 가능합니다.");
		    $('input[name="mktchk2_val"]').prop('checked', true);
		    return false;
		}
		
		validateForm(procForm, required);
	}
</script>