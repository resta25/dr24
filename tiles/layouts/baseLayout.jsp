<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/taglib.jspf" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="mobile-web-app-capable" content="yes">
<meta name="format-detection" content="telephone=no">

<script>
	$(function() {
		$.ajaxSetup({
			beforeSend: function () {
				$('#ajaxLoad').show();
			},
			complete: function () {
				$('#ajaxLoad').hide();
			}
		});
	});
</script>
-->

<style>
	/* 로딩 화면의 기본 스타일 */
	.loading-overlay {
		display: none; /* 기본적으로 숨김 */
		position: fixed;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		background-color: rgba(0, 0, 0, 0.5); /* 반투명 배경 */
		z-index: 9999;
		text-align: center;
	}

	.loading-overlay .spinner {
		position: absolute;
		top: 50%;
		left: 50%;
		transform: translate(-50%, -50%);
		font-size: 24px;
		color: #fff;
	}
</style>
</head>

<body>
	<div class="wrap main-wrap">
		<tiles:insertAttribute name="header" />
		<tiles:insertAttribute name="left" />
		<tiles:insertAttribute name="body" />
		
	</div>
	
	<script>
		
		
	</script>
</body>
</html>