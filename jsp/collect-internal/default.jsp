<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/taglib.jspf" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="/css/default.css">
</head>
<body>

	<div id="wrap">
			<div class="form">
				<form id="form-1" method="POST" accept-charset="utf-8">
					<div class="option-box">
						<div class="location">
							<img src="../image/icon-location.png">
							<span>내위치</span>
						</div>
						<div class="filter">
							<span>필터</span>
							<img src="../image/icon-filter.png">
						</div>
					</div>
					<!-- <div class="container">
						<div class="img-area">
							<img src="//static.resta.co.kr/event/v_${res.seq}/event_main_01.png">
							<input type="text" id="" name="" value="${res.eventSeq}" />
							<input type="text" id="" name="" value="${res.mcAdvertiser}" />
							<input type="text" id="" name="" value="${res.mcDesc}" />
							<input type="text" id="" name="" value="${res.advertiserName}" />
						</div>
					</div> -->
					<div class="container">
						<ul class="list">
							<c:forEach var="res" items="${ landing }" varStatus="status">
							<li class="item img-area">
								<!--<img src="//static.resta.co.kr/event/v_${res.seq}/event_main_01.png">-->
								<img src="../image/item-img.png">
								<input type="hidden" id="" name="" value="${res.eventSeq}" />
								<input type="hidden" id="" name="" value="${res.mcAdvertiser}" />
								<input type="hidden" id="" name="" value="${res.mcDesc}" />
								<input type="hidden" id="" name="" value="${res.advertiserName}" />
							</li>
							</c:forEach>
						</ul>
					</div>
					<button class="btn-top"><img src="../image/icon-arrow.png"></button>
				</form>
				<div class="navigation">
					<div class="home-box">
						<img src="../image/icon-home.png">
						<span class="title">홈</span>
					</div>
					<div class="find-box">
						<img src="../image/icon-find.png">
						<span class="title">탐색</span>
					</div>
					<div class="book-mark-box">
						<img src="../image/icon-book-mark.png">
						<span class="title">찜</span>
					</div>
					<div class="user-box">
						<img src="../image/icon-user.png">
						<span class="title">MY</span>
					</div>
				</div>
			</div>
		</div>
	
	<script>
		$(document).ready(function(){
			const $container = $(".container");
			const $btnTop = $(".btn-top");

			// container에 스크롤바가 있는지 체크하는 함수
			function hasScroll(el) {
				return el.get(0).scrollHeight > el.innerHeight();
			}

			// 로딩 완료 시 체크
			if (hasScroll($container)) {
				$btnTop.show();
			} else {
				$btnTop.hide();
			}

			// 버튼 클릭 → option-box 위치로 이동
			$btnTop.on("click", function(e){
				e.preventDefault();

				var targetOffset = $(".option-box").offset().top;

				$(".container").animate({ scrollTop: targetOffset }, 600);
			});
		});
	</script>
</body>
</html>