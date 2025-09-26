<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/taglib.jspf" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles"%>
<!DOCTYPE html>
<html lang="ko">
<head>
	<%
		String originalURI = (String) request.getAttribute("javax.servlet.forward.request_uri");

		String scheme = request.getScheme();  // "http" 또는 "https"
		String serverName = request.getServerName();  // "localhost"
		int serverPort = request.getServerPort();  // 9501

		String fullURL = scheme + "://" + serverName + originalURI;
	%>
<!-- Facebook OpenGraph -->
<meta property="og:title" content="${resVo.title}" />
<meta property="og:type" content="website" />
<meta property="og:url" content="<%= fullURL %>" />
<meta property="og:site_name" content="${resVo.name}" />
<meta property="og:description" content="" />
<meta property="og:locale:alternate" content="ko_KR" />

<meta name="subject" content="${resVo.title}" />
<meta name="description" content="">
<meta name="content-language" content="kr" />

<title>${resVo.title}</title>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="mobile-web-app-capable" content="yes">
<meta name="format-detection" content="telephone=no">
<link rel="stylesheet" href="/css/common.css" />
<!-- Google Tag Manager -->
<script>
	(function(w, d, s, l, i) {
		w[l] = w[l] || [];
		w[l].push({
			'gtm.start': new Date().getTime(),
			event: 'gtm.js'
		});
		var f = d.getElementsByTagName(s)[0],
			j = d.createElement(s),
			dl = l != 'dataLayer' ? '&l=' + l : '';
		j.async = true;
		j.src =
			'https://www.googletagmanager.com/gtm.js?id=' + i + dl;
		f.parentNode.insertBefore(j, f);
	})(window, document, 'script', 'dataLayer', 'GTM-NM28J73');
</script>
<!-- End Google Tag Manager -->
<!-- Global site tag (gtag.js) - Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-7V2Y5GXTTR"></script>
<script>
	window.dataLayer = window.dataLayer || [];

	function gtag() {
		dataLayer.push(arguments);
	}
	gtag('js', new Date());
	gtag('config', 'G-7V2Y5GXTTR', {
		'advertiser' : '${resVo.name}',
		'agent' : '${resVo.name}',
		'media' : '${resVo.mediaName}',
		'event_no' : '${resVo.eventSeq}',
		'site' : '${site}',
		'title' : '${resVo.title}',
		<% 
			if(originalURI.startsWith("/thank")){ 
		%>
			'action' : 'thanks',
		<% 
			}else{ 
		%>
			'action' : 'view',
		<% 
		} 
		%>
		
		'linker': {
			'accept_incoming': true
		}
	});
</script>
<% 
	if(originalURI.startsWith("/thank")){ 
%>
	${resVo.doneScript}
<% 
	}else{ 
%>
	${resVo.viewScript}
<% 
} 
%>
</head>
<body>
	<script src="//static.hotblood.co.kr/libs/jquery/1.12.4/jquery.min.js"></script>
	<script src="//static.hotblood.co.kr/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
	<link type="text/css" href="//static.hotblood.co.kr/libs/jqueryui/1.12.1/jquery-ui.min.css" rel="stylesheet" />
	<link type="text/css" href="//static.hotblood.co.kr/libs/animate/4.1.0/animate.min.css" rel="stylesheet" />

	<tiles:insertAttribute name="body" />

	<!--<script src="/js/common.js"></script>-->
	<script src="/js/common-util.js"></script>
	<script>
		$(function() {

		});
	</script>

</body>
</html>