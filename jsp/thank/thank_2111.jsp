<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
	@font-face {
    font-family: 'NanumSquareRound';
    src: url('https://cdn.jsdelivr.net/gh/projectnoonnu/noonfonts_two@1.0/NanumSquareRound.woff') format('woff');
    font-weight: normal;
    font-style: normal;
}
.thanks{background-color: #e9e9e9; overflow-y: scroll;}	
.thanks .thanks-container{min-height: 100vh; box-sizing: border-box; padding: 3% 5% 5em; box-sizing: border-box; position: relative; margin:0% auto 0; top:unset; left:unset; transform:unset; max-width: 818px !important; background: #f2f2ff;}

/* message */
.message{text-align: center; font-family: 'NanumSquareRound';}
.message .img-area{}
.message .img-area.dot{width: 3%; margin: 0 auto;}
.message .img-area.dot img{width: 100%;}

/* btn */
.thanks .btn-group .btn_confirm{display: block; background-color: transparent; width: 65%; margin: 0 auto; padding: 0;}
.thanks .btn-group .btn_confirm img{width: 100%;}

.after-box {margin-bottom: 5%;}

/* 바로가기 버튼 */
.after-btn,
.review-btn {background: #6467e6; color: #fff; font-size: 60%; padding: 0.4em 1.2em; border-radius: 0.4em; position: absolute; bottom: 8%; right: 5%;}

/* popup */
.popup {position: absolute; z-index: 999; width: 90%; margin: 0 auto; top: 50%; left: 50%; transform: translate(-50%, -50%); }
.popup img {width: 100%;}
.popup .check-btn {position: absolute; bottom: 6%; left: 50%; transform: translate(-50%, 0%); font-size: 275%; padding: 4% 0; font-weight: 700; color: #fff; background: #6467e6; width: 80%; border-radius: 30px; cursor: pointer;}

.overlay {z-index: 888; position: fixed; width: 100vw; height: 100vh; opacity: 0.5; background-color: #000;}

@media screen and (max-width: 500px){
	.popup .check-btn {font-size: 175%; padding: 4% 0; border-radius: 20px;}
	.after-btn, .review-btn {bottom: 5%;}
}
</style>
<div class="overlay"></div>
<div class="thanks">
	<div class="thanks-container">
		<h1 class="blind">이벤트 등록 완료</h1>

		<div class="popup">
			<img src="//static.resta.co.kr/event/liting_thanks/thank_img_txt.png">
			<span class="check-btn">확인</span>
		</div>

		<div class="message">
			<div class="img-area after-box">
				<img src="//static.resta.co.kr/event/liting_thanks/thank_img_01.png">
				<a class="after-btn" href="https://tampage.co.kr/7690/S5920?media=2" target="_blank">바로가기</a>
			</div>
			<div class="img-area review-box">
				<img src="//static.resta.co.kr/event/liting_thanks/thank_img_02.png">
				<a class="review-btn" href="https://m.place.naver.com/hospital/38673363/review/visitor" target="_blank">바로가기</a>
			</div>
		</div>

		<!-- <p class="btn-group"><a href="#" onClick="fnHisBack();" class="btn btn_confirm"><img src="//static.resta.co.kr/event/thanks/btn_thx_01.png"></a></p> -->
	</div>
</div>
<script>
	blockSourceView();
	
	function fnHisBack(){
		//sessionStorage.setItem("historyBackReloaded", "true");
		//history.back()
		location.href=sessionStorage.getItem("historyBackReloaded");
	}
	
	$('.popup .check-btn').on('click', function(){
		$('.popup').hide();
		$('.overlay').hide();
	})
	
	function blockSourceView(){
		document.onkeydown = function (e) {
			if (e.code === 'F12') {
				e.preventDefault();
				e.returnValue = false;
			}
		};

		// 우클릭 방지
		document.oncontextmenu = function () {
			return false;
		};

		// 드래그 방지
		document.ondragstart = new Function('return false');

		// 선택 방지
		document.onselectstart = new Function('return false');
	}
</script>	