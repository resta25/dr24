<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/taglib.jspf" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<br />
	<br />
	<c:forEach var="res" items="${ landing }" varStatus="status">
	<div id="wrap">
			<div class="form">
				<form id="form-1" method="POST" accept-charset="utf-8">
					<div class="container">
						<div class="img-area">
							<img src="//static.resta.co.kr/event/v_${res.seq}/event_main_01.png"
								onerror="this.onerror=null; this.src='//static.resta.co.kr/event/v_${res.seq}/event_main_01.jpg';">
						</div>
					</div>
				</form>
			</div>
		</div>
		<br />
	</c:forEach>
</body>
</html>