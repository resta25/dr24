<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<style>
* {margin: 0; padding: 0; box-sizing: border-box !important; font-family: 'noto sans kr', sans-serif; line-height: 1.5; font-weight: 400;}

body::-webkit-scrollbar {display: none;}

.hide {display: none !important;}
.bg_main {background-color: #f2f2f2;}
.c_red {color: #ff3;}
.mb_3{padding: 0.4em 1.5em !important; margin-right: 5%;}
.agree_btn_box .chat_box.disagree_btn {display: flex; align-items: center;}

#wrap {height: 100vh; background-color: #f8f2ff;}
.form {padding-top: 5% !important; padding: 0 3%; overflow-y: scroll; background-color: #f8f2ff; position: relative;}
.form::-webkit-scrollbar {display: none;}

/* 공통 폰트 사이즈 */
.chat_box, .input_box .next_btn, .form .inp, input[type="submit"] {font-size: 150%; letter-spacing: -1px;}
.chat_box, .input_box, .chat_set.left .progress_box .progress_txt {border-radius: 0.5em;}

/* 공통 border */
.chat_set.left .chat_profile img, .chat_set.left .chat_box {border: 1px solid #ddd;}

.chat_set:not(:last-child) {margin-bottom: 4%;}

.top_fixed_img {z-index: 99; position: sticky; top: 0; padding: 5% 3% 2%; background-color: #f2f2f2;}

/* 채팅 left */
.chat_set.left {display: grid; grid-template-columns: 1fr 9fr; gap: 2%;}
.chat_set.left:not(:first-of-type){align-items: end;}
.chat_set.left .chat_profile img {width: 100%; border-radius: 99em;}
.chat_set.left .progress_box .progress_txt {display: inline-block; margin-bottom: 1%; padding: 0.2em 0.4em 0.3em; font-size: 24px; font-weight: 700;background-color: #005dc7; color:#fff;}
.chat_set.left .chat_box {width: 6em; height: 2.3em; display: inline-block; padding: 0.4em 6.1em 0.4em 0.7em; background-color: #fff; transform-origin: left top; animation: .3s chatBoxSizeUp 0.5s forwards;}
.chat_set.left .chat_box .chat_txt {opacity: 0; animation: 0.3s fadeIn 0.6s forwards;}

.open_txt {width: 6em; height: 2.3em; display: inline-block; padding: 0.4em 6.7em 0.4em 0.7em; background-color: #fff; transform-origin: left top; animation: .3s chatBoxSizeUp 0.5s forwards; font-size: 150%; border: 1px solid #ddd; border-radius: 0.5em; margin-bottom: 2%;}

#em {font-style: normal; color:#730cff; font-weight: 700;}

/* 채팅 right */
.chat_set.right {display: flex; justify-content: flex-end;}
.chat_set.right .chat_box {padding: 0.3em 0.6em 0.4em; font-weight: 700; background-color: #dcdce4;}
.chat_set.right .chat_box.agree_btn, .chat_set.right .chat_box.disagree_btn {display: block; cursor: pointer; display: flex; align-items: center;}
.chat_set.right .chat_box.disagree_btn {background-color:#dcdce4; color:#000;}
.chat_set.right .chat_box.agree_btn.selected,.chat_set.right .chat_box.disagree_btn.selected, .chat_set.right .chat_box.input_box_changed {color: #fff; background-color: #730cff;}

/* chat_box 로딩 */
.chat_set.left .chat_box {position: relative; overflow: hidden;}
.loader_box {position: absolute; top: 0; left: 0; display: flex; align-items: center; justify-content: center; width: 100%; height: 100%; background-color: #fff;}
.loader_box .loader {position: relative; z-index: 9; width: 0.5em; height: 0.5em; border-radius: 50%; background-color: #000; box-shadow: 1em 0 #000, -1em 0 #000; animation: flash 0.3s ease-out infinite alternate;}

/* 설문 */
.question_box .q_select label {position: relative; cursor: pointer;}
.question_box .q_select label input::after {display: none; content: ''; position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%);}
.question_box .q_select label input:checked + .chat_box {color:#fff; background-color: #730cff;}

.input_box {width: 75%; display: flex; align-items: center; grid-template-columns: 3fr 1fr; padding-left: 0.7em; border: 0.2em solid #740cff; background-color: #fff;}
.input_box input[name="phone"] {width: 100%; height: 40px;}
.input_box .next_btn {width: 40%; padding: 0.4em 0.7em;  text-align: center; font-weight: 700; border-radius: 0.3em 0 0 0.3em; cursor: pointer; background-color: #740cff;color: #fff;}

input[type="submit"] {padding: 0.2em 0.7em; cursor: pointer; text-align: center; font-weight: 700; border: none; border-radius: 0.3em 0 0 0.3em; color: #000; background-color: #ffa200;}
.form .description {text-align: right;}
.form .description p,
.form .description span {font-size: 80%; padding: 0; font-weight: normal;}
.notice {margin-top: 2%; text-align: center; font-size: 90%; font-weight: 700;}
.agree_txt {cursor: pointer; text-decoration: none; color: #730cff; font-weight: 700;}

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

/* coments */
.comments{position: absolute; bottom: 4%; width:24.5%; right:3.9%; border:none; height:35.5%; padding:0; background-color: transparent;}
.comments .box{height:100%;}
.comments .box .cnt{background: #24c13a; padding:6% 10%;}
.comments .box .list{ width:100%;}
.comments .box .list li{padding-left:4%; font-size:0.8em;}

/* count */
.today > span{position:absolute;top:63%;left:10%;letter-spacing:-1px;font-size:300%;font-weight:700;color:#000;font-family:'Sandoll GyeokdongGL2', sans-serif;}
.count{position:absolute;top:79%;left:17%;font-size:300%;color:#ff136c;font-weight:700;font-family:'Sandoll GyeokdongGL2', sans-serif; font-family: 'noto sans kr';}
.count span {font-family: 'noto sans kr';}

.last {flex-flow: column; align-items: end;}
.agree_btn_box {display: flex; width: 30%; justify-content: flex-end;}
/* .next_btn-phone {color: #ffef64 !important;} */

.submit {display: none;}

/* 동의 팝업 */
.agree-popup {background: #fff; text-align: center; padding: 2rem; position: absolute; top: 40%; left: 50%; transform: translate(-50%, -50%); width: 50%;
border-radius: 0.7rem; z-index: 999; display: none;}
.agree-popup .popup-txt {font-size: 1.2rem;}
.agree-popup .btn-check {background: #000; color: #fff; padding: 0.5rem 1rem; margin: 1rem auto 0; width: max-content; border-radius: 0.7rem; cursor: pointer;}

@media screen and (max-width: 500px){
    /* 공통 폰트 사이즈 */
    .chat_box, .input_box .next_btn, .form .inp, input[type="submit"] {font-size: 3.2vw;}
    .chat_set.left .progress_box .progress_txt {font-size: 3.2vw;}

    .form .description, .notice {font-size: 2vw;}

    .agreeModalBox {padding: 12% 4% 5%; width: 95%;} /* 모달창 */
    .today > span {font-size: 160%;}
    .count {font-size: 160%; top: 78%; left: 16%;}
    .open_txt {font-size: 96%;}
    .next_btn.next_btn-phone {font-size: 3.2vw; width: 44%;}
    .input_box input[name="phone"] {height: 28px;}

    .agree-popup {width: 80%; padding: 1rem;}
	.agree-popup .popup-txt{font-size: 1rem;}
}

@media screen and (max-width: 375px){
}
/* loader animation */
@keyframes flash {
    0% { background-color: #0002; box-shadow: 1em 0 #0002, -1em 0 #000; }
    50% { background-color: #000; box-shadow: 1em 0 #0002, -1em 0 #0002; }
    100% { background-color: #0002; box-shadow: 1em 0 #000, -1em 0 #0002;}
}

@keyframes chatBoxSizeUp {
    100% {width: auto; height: auto;}
}

@keyframes fadeIn {
    0% {opacity: 0;}
    100% {opacity: 1;}
}


@import url('https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@100..900&display=swap');

</style>

<!-- 폰트 -->
<script type="module" src="https://ryj9d86xjh.execute-api.ap-northeast-2.amazonaws.com/v1/api/js/drop_fontstream_js/?sid=gAAAAABmVrmvqwDITtEP3dZ9ExESjTa9OpFAigrOm2ZPYGU6ft8djZGQIU1yQ3r0su3FaSf0axFkohrXyaKaegenr6RoQEiP7-JAsQY0pw8OMqGTa9ZyeRu3pU6VsHI6jTXJ8iol5cH9EWjPgvN1-rVyWH30953SJ5wSbgE1nYE6oTLOKOiWgLjQllTCg2GzljPK8tIqC1RMn_u2izCzhoBGvFaf7-Ss6OOyVTaZayu8y8I21-wqWinpRYFJNyDcOX4Vgab9RPcS" charset="utf-8"></script>
<!-- //INCLUDES -->
<link rel="preconnect" href="https://fonts.googleapis.com"> <!-- 구글폰트 Noto Sans -->
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin> <!-- 구글폰트 Noto Sans -->
<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@100;200;300;400;500;600;700;800;900&display=swap" rel="stylesheet"> <!-- 구글폰트 Noto Sans -->
<!-- INCLUDES// -->

<div class="overlay"></div>
<div id="wrap"> 
    <div class="container">
		<div class="img-area">
            <img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg">
            <div class="today"><span><?=date("n월 d일 오늘 마지막")?></span></div>
            <div class="count">남은 시간 : <span>60</span>초</div>
            <div class="comments">
                <div class="box">
                    <div class="list"></div>
                </div>
            </div>
            <div class="subscribe" data-limit="10" style="display: none;"></div>
            <script>setInterval(function(){$('.comments li:first').slideUp(function(){$(this).show().parent().append(this)})},2000);</script>
        </div>    
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>  
	</div>

    <div class="container bg_main">
        <div class="form">
            <form id="form-1" method="POST" accept-charset="utf-8">

                <!-- chat01 -->
                <div class="chat_set left" data-value="1">
                    <div class="chat_profile"><img src="//static.resta.co.kr/event/v_${eventSeq}/profile.png"></div>
                    <div class="chat_container">
                        <p class="open_txt">안녕하세요!<br>
                            미관상은 물론 건강과 기능을 고려하여<br>
                            자신의 체형에 맞는 볼륨과 라인을<br>
                            찾아드리겠습니다.
                        </p>
                        <div class="chat_box">
                            <div class="chat_txt">
                                혜택 제공을 위한 <u class="agree_txt">개인정보 수집 및 이용</u>에 <br>동의해 주세요.
                            </div>
                            <div class="loader_box">
                                <span class="loader"></span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="chat_set right hide" data-value="1">
                    <input name="agBox" type="checkbox" checked>
                    <div class="agree_btn_box">
                        <div class="chat_box agree_btn mb_3 agree-btn">예</div>
                        <a href="#" class="chat_box disagree_btn">아니오</a>
                    </div>
                </div>

                <div class="agree-popup">
                    <div class="popup-txt">본인 아닌 신청 적발 시<br>즉시 법적 조치 및 형사처벌됩니다.</div>
                    <div class="btn-check">확인</div>
                </div>

                <!-- chat02 -->
                <div class="chat_set left hide" data-value="2">
                    <div class="chat_profile"><img src="//static.resta.co.kr/event/v_${eventSeq}/profile.png"></div>
                    <div class="">
                        <div class="chat_container">
                            <div class="chat_box">
                                <div class="chat_txt"><span id="em">고민 사항</span>을 선택해주세요.</div>
                                <div class="loader_box">
                                    <span class="loader"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="chat_set question_box right hide" data-value="2">
                    <div class="q_select">
                        <label><input type="radio" name="tadd1" value="크기"><div class="chat_box">크기</div></label>
                        <label><input type="radio" name="tadd1" value="처짐"><div class="chat_box">처짐</div></label>
                        <label><input type="radio" name="tadd1" value="비대칭"><div class="chat_box">비대칭</div></label>
                        <label><input type="radio" name="tadd1" value="유두 위치"><div class="chat_box">유두 위치</div></label>
                        <label><input type="radio" name="tadd1" value="습진 발진"><div class="chat_box">습진 · 발진</div></label>
                        <label><input type="radio" name="tadd1" value="기타"><div class="chat_box">기타</div></label>
                    </div>
                </div>

                <!-- chat03 -->
                <div class="chat_set left hide" data-value="3">
                    <div class="chat_profile"><img src="//static.resta.co.kr/event/v_${eventSeq}/profile.png"></div>
                    <div class="">
                        <div class="chat_container">
                            <div class="chat_box">
                                <div class="chat_txt"><span id="em">현재 가슴 컵 사이즈</span>를 선택해 주세요.</div>
                                <div class="loader_box">
                                    <span class="loader"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="chat_set question_box right hide" data-value="3">
                    <div class="q_select">
                        <label><input type="radio" name="tadd2" value="C컵"><div class="chat_box">C컵</div></label>
                        <label><input type="radio" name="tadd2" value="D컵"><div class="chat_box">D컵</div></label>
                        <label><input type="radio" name="tadd2" value="E컵"><div class="chat_box">E컵</div></label>
                        <label><input type="radio" name="tadd2" value="F컵"><div class="chat_box">F컵</div></label>
                        <label><input type="radio" name="tadd2" value="G컵 이상"><div class="chat_box">G컵 이상</div></label>
                    </div>
                </div>

                <div class="chat_set left hide" data-value="4">
                    <div class="chat_profile"><img src="//static.resta.co.kr/event/v_${eventSeq}/profile.png"></div>
                    <div class="">
                        <div class="chat_container">
                            <div class="chat_box">
                                <div class="chat_txt"><span id="em">희망 가슴 컵 사이즈</span>를 선택해 주세요.</div>
                                <div class="loader_box">
                                    <span class="loader"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="chat_set question_box right hide" data-value="4">
                    <div class="q_select">
                        <label><input type="radio" name="tadd3" value="B컵"><div class="chat_box">B컵</div></label>
                        <label><input type="radio" name="tadd3" value="C컵"><div class="chat_box">C컵</div></label>
                        <label><input type="radio" name="tadd3" value="D컵"><div class="chat_box">D컵</div></label>
                        <label><input type="radio" name="tadd3" value="E컵"><div class="chat_box">E컵</div></label>
                    </div>
                </div>

                <div class="chat_set left hide" data-value="5">
                    <div class="chat_profile"><img src="//static.resta.co.kr/event/v_${eventSeq}/profile.png"></div>
                    <div class="">
                        <div class="chat_container">
                            <div class="chat_box">
                                <div class="chat_txt"><span id="em">고려 사항</span>을 선택해주세요.</div>
                                <div class="loader_box">
                                    <span class="loader"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="chat_set question_box right hide" data-value="5">
                    <div class="q_select">
                        <label><input type="radio" name="tadd4" value="크기"><div class="chat_box">크기</div></label>
                        <label><input type="radio" name="tadd4" value="모양"><div class="chat_box">모양</div></label>
                        <label><input type="radio" name="tadd4" value="비용"><div class="chat_box">비용</div></label>
                        <label><input type="radio" name="tadd4" value="통증"><div class="chat_box">통증</div></label>
                        <label><input type="radio" name="tadd4" value="흥터"><div class="chat_box">흥터</div></label>
                        <label><input type="radio" name="tadd4" value="마취"><div class="chat_box">마취</div></label>
                        <label><input type="radio" name="tadd4" value="기타"><div class="chat_box">기타</div></label>
                    </div>
                </div>

                <div class="chat_set left hide" data-value="6">
                    <div class="chat_profile"><img src="//static.resta.co.kr/event/v_${eventSeq}/profile.png"></div>
                    <div class="">
                        <div class="chat_container">
                            <div class="chat_box">
                                <div class="chat_txt"><span id="em">이름</span>을 입력해 주세요.</div>
                                <div class="loader_box">
                                    <span class="loader"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="chat_set right hide" data-value="6">
                    <div class="input_box">
                        <input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="성함"/>
                        <span class="next_btn next_btn-name">다음</span>
                    </div>
                    <div class="chat_box input_box_changed hide"></div>
                </div>

                <!-- chat05 -->
                <div class="chat_set left hide" data-value="7">
                    <div class="chat_profile"><img src="//static.resta.co.kr/event/v_${eventSeq}/profile.png"></div>
                    <div class="">
                        <div class="chat_container">
                            <div class="chat_box">
                                <div class="chat_txt"><span id="em">연락처</span>를 입력해 주세요.</div>
                                <div class="loader_box">
                                    <span class="loader"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="chat_set right hide last" data-value="7">
                    <div class="input_box">
                        <input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="연락처"/>
                        <span class="next_btn next_btn-phone">비용 알아보기</span>
                    </div>
                    <div class="submit"><input type="image" onclick="fnForm(event,'form-1')" class="btn_submit" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb_05.png"/></div>
                    <p class="notice">※ 장난·허위·타인정보 입력 시, 법적 처벌(5년 이하 징역·5천만 원 이하 벌금)을 받을 수 있습니다.</p>
                    <div class="description">
                        <p id="event-period">이벤트 기간 :<?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
                        <span>대상 :  ${resVo.target}</span>
                        <!-- <div class="notice">* 개인에 따라 모낭염이나 출혈 등의 부작용이 발생할 수 있습니다.</div> -->
                    </div>
                    <div class="chat_box input_box_changed hide"></div>
                </div>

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

    <div class="container_bottom">
        <!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div> -->
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
    $(document).ready(function () {
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
        getComment(`${eventSeq}`);
	})

    // 상단 오늘 날짜
    $(function () {
        const today = new Date();
        const month = today.getMonth() + 1; // 월: 1~12
        const day = today.getDate().toString().padStart(2, '0'); // 일: 항상 두 자리수로

        const text = month + '월 ' + day + '일 오늘 마지막';
        $('.today span').text(text);
    });

    function returnComment(resultData, meoreData){
        resultData.forEach(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<li style="overflow: hidden; display: list-item;">' + data[v].name + '|' + data[v].phone + '<br>' + '신청했습니다' + '</li>';
                $('.comments .box .list').append(html);
            }
        });
    }

    function returnComment(resultData, meoreData){
        resultData.forEach(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<li style="overflow: hidden; display: list-item;">' + data[v].name + '|' + data[v].phone + '<br>' + '신청했습니다' + '</li>';
                $('.comments .box .list').append(html);
            }
        });
    }
    
    // 개인정보처리방침 클릭 시 오픈
    $('.agree_txt').on('click', function() {
        $('.agreeModalBox').fadeIn();
        $('.overlay').fadeIn();
    });

    // 개인정보처리방침 닫기 버튼 클릭 시 클로징
    $('.agreeModalBox .closeBtn').on('click', function() {
        $('.agreeModalBox').fadeOut();
        $('.overlay').fadeOut();
    });

    // 개인정보 동의 이벤트
    $('.agree_btn').on('click', function() {
        $(this).addClass('selected');
    });
    $('.disagree_btn').on('click', function() {
        $(this).addClass('selected');
    });

    
	// 팝업 관련 이벤트
	$('.agree-btn').on('click',function(){
		$('.overlay').fadeIn()
		$('.agree-popup').fadeIn()
	})
	$('.btn-check').on('click',function(){
		$('.overlay').fadeOut()
		$('.agree-popup').fadeOut()
	})


    // 설문 답변 셀렉 시, 나머지 셀렉 없애기
    $('.question_box .q_select label input').on('click', function() {
        var selectedInputName = $(this).attr('name');

        $('.question_box .q_select label input[name="' + selectedInputName + '"]:not(:checked) + .chat_box').css('display', 'none');
    });

    function showNextComment(currentValue, nextValue, isLeft) {
        var selector = isLeft ? '.chat_set.left' : '.chat_set.right';

        $('.chat_set.left[data-value="' + nextValue + '"]').removeClass('hide').hide().fadeIn(function() {
            $(this).find('.loader_box').delay(200).fadeOut(); // loader
        });

        if (selector) {
            setTimeout(function () {
                $('.chat_set.right[data-value="' + nextValue + '"]').removeClass('hide').hide().fadeIn(function () {
                });
            }, 1000);
        }
    }

    showNextComment(0, 1, false); // 맨 처음 대화창 이펙트

    // 동의 버튼 클릭 시
    $('.agree_btn').on('click', function () {
        $(this).text('예');
        $('.disagree_btn').hide();
        showNextComment(1, 2, true); // Show next chat_set.left
        showNextComment(1, 2, false); // Show next chat_set.right
        scrollToBottom();
    });
    
    // 미동의 버튼 클릭 시
    $('.disagree_btn').on('click', function (e) {
        $(this).text('아니오');
        $('.agree_btn').hide();
        showNextComment(1, 2, true); // Show next chat_set.left
        showNextComment(1, 2, false); // Show next chat_set.right
        scrollToBottom();

        event.preventDefault();
    });

    // add1, add2 설문 셀렉 시
    $('input[name*="tadd"]').on('change', function () {
        var currentValue = $(this).closest('.chat_set').data('value');
        var nextValue = currentValue + 1;

        showNextComment(currentValue, nextValue, true); // Show next chat_set.left
        showNextComment(currentValue, nextValue, false); // Show next chat_set.right
        scrollToBottom();
    });

    // 이름 입력란 - 다음 버튼 클릭 시
    $('.input_box .next_btn-name').on('click', function () {      
        var nameValue = $('input[name="name"]').val();
    
        if(nameValue.length > 1) {
            $('.chat_set[data-value="6"] .chat_box.input_box_changed').text(nameValue).removeClass('hide').hide().fadeIn();
            $('.chat_set[data-value="6"] .input_box').addClass('hide');
        
        } else {
            alert('정확한 이름을 입력해 주세요.');
            return false;
        }       

        showNextComment(6, 7, true); // Show next chat_set.left
        showNextComment(6, 7, false); // Show next chat_set.right
        scrollToBottom();
    });   

    // 연락처 입력란 - 다음 버튼 클릭 시
    $('.input_box .next_btn-phone').on('click', function () {

        setTimeout(function(){ 
            $('.btn_submit').trigger('click')
        }, 500);
    });


    // 원하는 위치로 이동
    function scrollToBottom() {
        $("html, body").delay(1200).animate({ scrollTop: $(document).height() }, 1000, 'linear');
    }

    // 버튼 클릭 시 현재 열린 창 닫기
    function windowClose() {
        window.close();
        self.close();
        window.opener = window.location.href;
        window.open('about:blank', '_self').close();
    }

   function fnForm(event, formId){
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
		
		let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`);
		if (!selectedRadio3) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add3']").value = selectedRadio3.value;
		}

		let selectedRadio4 = procForm.querySelector(`input[name="tadd4"]:checked`);
		if (!selectedRadio4) {
			alert("설문을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add4']").value = selectedRadio4.value;
		}

		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문'
			,'add2': '설문'
			,'add3': '설문'
			,'add4': '설문'
			// ,'branch': '지점'
			,'agBox': '개인정보'
		};
		
		validateForms(procForm, required);
	}
</script>