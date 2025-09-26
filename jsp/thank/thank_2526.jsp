<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
	@font-face {
    font-family: 'NanumSquareRound';
    src: url('https://cdn.jsdelivr.net/gh/projectnoonnu/noonfonts_two@1.0/NanumSquareRound.woff') format('woff');
    font-weight: normal;
    font-style: normal;
}
.thanks{background-color: #fff; overflow-y: scroll;}	
.thanks .thanks-container{padding: 0 5% 5em; box-sizing: border-box; position: relative; margin:15% auto 0; top:unset; left:unset; transform:unset;}

/* message */
.message{text-align: center; font-family: 'NanumSquareRound'; position: relative; width: 100%;}
.message .img-area:nth-child(1){position: absolute; top: -15%; left: 50%; transform: translateX(-50%); z-index: 9; width: 100%; margin: 0;}
.message .img-area:nth-child(2){margin: 10%;}
.message .img-area.dot{}
.message .img-area.dot img{width: 100%;}

/* btn */
.thanks .btn-group .btn_confirm{display: block; background-color: transparent; width: 65%; margin: 0 auto; padding: 0;}
.thanks .btn-group .btn_confirm img{width: 100%;}

</style>
<div class="thanks">
	<div class="thanks-container">
		<h1 class="blind">이벤트 등록 완료</h1>
		<div class="message">
			<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/thx_01.png"></div>
			<div class="img-area dot"><img src="//static.resta.co.kr/event/v_${eventSeq}/thx_03.png"></div>
			<div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/thx_02.png"></div>
		</div>
		<p class="btn-group"><a href="#" onClick="fnHisBack();" class="btn btn_confirm"><img src="//static.resta.co.kr/event/v_${eventSeq}/btn_thx_01.png"></a></p>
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