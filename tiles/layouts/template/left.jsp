<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>	

<section class="side-section">
	<aside>
		<div class="login-user">
			<!-- user 이미지가 없을 경우 img-box에 no-image 클래스 추가 -->
			<div class="img-box no-image" id="imgBox">
				<img src="${ sessionScope.s_my_img }" class="user-img" alt="" />
			</div>
			<span class="info-box">
				<span class="name info"><c:out value="${sessionScope.s_name}" /></span>
				<span class="auth info">
					<c:if test = "${ sessionScope.s_grp == 'superadmin'}">
						슈퍼관리자
					</c:if>
					<c:if test = "${ sessionScope.s_grp == 'admin' }">
						관리자
					</c:if>
					<c:if test = "${ sessionScope.s_grp == 'developer' }">
						개발자
					</c:if>
					<c:if test = "${ sessionScope.s_grp == 'user' }">
						직원
					</c:if>
					<c:if test = "${ sessionScope.s_grp == 'agency' }">
						광고대행사
					</c:if>
					<c:if test = "${ sessionScope.s_grp == 'advertiser' }">
						광고주
					</c:if>
					<c:if test = "${ sessionScope.s_grp == 'guest' }">
						게스트
					</c:if>
				</span>
			</span>
			<button class="btn-set-option"></button>
			<div class="option">
				<ul>
					<li class="option-item mypage">
						<!--<a href="/mypage">마이페이지</a>-->
						<button class="btn-open-mypage">마이페이지</button>
					</li>
					<c:if test = "${ sessionScope.s_grp == 'superadmin' || sessionScope.s_grp == 'admin' || sessionScope.s_grp == 'developer' ||sessionScope.s_grp == 'user' }">
						<li class="option-item">
							<a href="/member/list?page=1&pageSize=10" >회원 관리</a>
						</li>
						<li class="option-item">
							<a href="/company/list?page=1&pageSize=10&scStartDate=&scEndDate=&scId=&scKey=">권한 관리</a>
						</li>
					</c:if>
				</ul>
			</div>
		</div>
		<div class="input-box">
			<input type="text" placeholder="Search" id="searchWord" onKeyup="fnSearch();"/>
		</div>
		<div class="media-group">
			<!--플로팅 박스 추가-->
			<span class="floating-box">
				<p class="float-text"></p>
				<button class="btn-close-float" onclick="closeFloatingBox(event);">확인</button>
			</span>
			
			<ul class="media-total">
				<li class="total" onclick="fnTotal();">
					<span class="name">Total</span>
					<span class="num" id="dbTotalCnt"><fmt:formatNumber value="0" type="number" pattern="#,###"/></span>
				</li>
			</ul>
			<ul class="media-list" id="pinUl">
			</ul>
		</div>
		<div class="menu">
			<ul class="menu-list">
				<c:if test = "${ sessionScope.s_grp == 'superadmin' || sessionScope.s_grp == 'admin' || sessionScope.s_grp == 'developer' ||sessionScope.s_grp == 'user' }">
					<li class="menu-item"><a href="/manage/ad">광고관리</a></li>
					<li class="menu-item"><a href="/db/list?page=1&pageSize=10&onkey=&scStartDate=&scEndDate=&scId=&scKey=&onDesc=&scAdmit=">결과정보 관리</a></li>
					<li class="menu-item"><a href="/manage/event">URL관리</a></li>
					<li class="menu-item"><a href="/manage/media">광고매체관리</a></li>
					<li class="menu-item"><a href="/manage/advertiser">광고주 관리</a></li>
					<li class="menu-item"><a href="/manage/conversion">전환 정보 관리</a></li>
				</c:if>
				<c:if test = "${ sessionScope.s_grp == 'agency' || sessionScope.s_grp == 'advertiser' || sessionScope.s_grp == 'guest' }">
					<li class="menu-item"><a href="/db/list?page=1&pageSize=10&onkey=&scStartDate=&scEndDate=&scId=&scKey=&onDesc=&scAdmit=">결과정보 관리</a></li>
				</c:if>
				
			</ul>
		</div>
		<footer>
			<h1 class="logo">
				<img src="../../images/logo/logo.png" alt="" />
			</h1>
			<button id="btnLogOut" onClick="fnLogout();" class="btn-logout"></button>
		</footer>
	</aside>

	<div class="mypage-wrap">
		<div class="overlay-mypage"></div>
		<div class="popup popup-mypage">
			<header class="popup-header">
				<button class="btn-close-popup"></button>
			</header>
			<div class="container">
				<div class="manage-info-group">
					<span class="title">마이페이지</span>
					<div class="content">
						<form action="">
							<div class="input-box">
								<span class="media-name">회원정보</span>
								<div class="profile-group">
									<div class="profile-box">
										<span class="profile-img">
											<img src="${ s_my_img }" alt="" />
										</span>
									</div>
									<div class="btn-box">
										<label for="fileInput" class="btn-set-img">
											<input type="file" class="file-input" id="fileInput" accept="image/*" hidden onchange="onFileSelected(event)" />
												등록하기 
											</label>
										<span class="border"></span>
										<button type="button" class="btn-delete-img" onClick="fnImgDelete();">
											삭제하기
										</button>
									</div>
								</div>
							</div>
							<div class="input-box">
								<span class="input-id">아이디</span>
								<input type="text" readonly value="${ s_mem_id }" id="id" placeholder="매체명을 입력해 주세요." />
							</div>
							<div class="input-box">
								<span class="input-email">이메일</span>
								<input type="text" readonly value="${ s_email }" id="memberEmail" placeholder="매체명을 입력해 주세요." />
							</div>
							<div class="input-box">
								<div class="label-box">
									<span class="input-prev-pw">기존 비밀번호</span>
									<span class="helper-text" >기존 비밀번호가 일치하지 않습니다.</span>
								</div>
								<input type="password" id="currentPassword" placeholder="기존 비밀번호"/>
							</div>
							<div class="input-box pw-box">
								<div class="label-box">
									<span class="input-prev-pw">신규 비밀번호</span>
									<span class="helper-text">비밀번호가 서로 일치 하지 않습니다.</span>
								</div>
								<input type="password" id="newPassword" id="newPassword" placeholder="신규 비밀번호" />
							</div>
							<div class="input-box pw-check-box">
								<div class="label-box">
									<span class="input-new-pw">비밀번호 확인</span>
									<span class="helper-text">비밀번호가 서로 일치 하지 않습니다.</span>
								</div>
								<input type="password" id="confirmPassword" placeholder="비밀번호 확인"/>
							</div>
							<div class="btn-box">
								<button type="button" class="btn-cancel">취소</button>
								<button type="button" class="btn-edit" onClick="fnUpdate();">수정</button>
							</div>
							<input type="hidden" id="myId" value="${ s_id }" placeholder="비밀번호 확인"/>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
<!-- .layer-popup에 active 클래스 추가시 팝업 보임 -->
<div class="layer-popup" id="layerPopup">
	<div class="layer-content">
		<p class="layer-text" id="layerContent">전체 공통 레이어 팝업</p>
		<button class="btn-layer-confirm">확인</button>
	</div>
</div>
<input type="hidden" id="pins" value="" />
<input type="hidden" id="menu" value="${ menu }" />
<script src="/js/layerPopup.js"></script>
<script>
	$(function() {
		init();
		pinList();
	});
	
	let layerPopup		= document.getElementById("layerPopup")
	let layerContent	= document.getElementById("layerContent")
	
	function fnImgDelete(){
		
		data = {
				}

		var formData = new FormData();
		
		$.ajax({
			type:"POST",
			url: "/deleteMyImg.ajax",
			processData: false,
			contentType: false,
			data: formData,
			beforeSend: function() {
				// AJAX 요청 시작 전에 로딩 상태 표시
				$('#loading').show();
			},
			complete: function() {
				// AJAX 요청이 끝나면 로딩 상태 숨기기
				$('#loading').hide();
			},
			success: function(rtn){
				if(rtn.resultData == "10"){
					layerPopup.classList.add("active");
					layerContent.innerText = "프로필 이미지가 삭제 되었습니다.";
					$('.profile-img img').attr('src', '');
					
					document.getElementById('imgBox').classList.add('no-image');
				}else{
					//alert('관리자에게 문의 바랍니다.');
					layerPopup.classList.add("active");
					layerContent.innerText = "관리자에게 문의 바랍니다.";
					return;
				}
			},
			err: function(err){
			  console.log("err:", err)
			}, 
		});
	}
	
	function fnTotal(){
		if (window.location.pathname == "/manage/ad") {
			fnSearchInit();
		}else if (window.location.pathname == "/db/list") {
			fnLeftSearchTotal();		
		}
		
	}
	
	function fnSearch(){
		//console.log('fnSearch');
		let word = document.getElementById('searchWord').value;
		let searchUl = document.getElementById('pinUl');
		let liItems = searchUl.getElementsByTagName("li");
		
		for (const li of liItems) {
			const spans = li.querySelector("span.name");
			
			if (spans.textContent.includes(word)) {
				li.style.display = "flex";
			} else {
				li.style.display = "none";
			}
		}
	}
	
	function pinList(){
		//console.log('pinList');
		let pins 		= document.getElementById("pins").value;
		let scStartDate = document.getElementById("scStartDate").value;
		let scEndDate 	= document.getElementById("scEndDate").value;
		let menu 		= document.getElementById("menu").value;
		let scKey 		= "${scKey}"//document.getElementById("onKey").value;
		let onKey 		= "${onKey}"//document.getElementById("onKey").value;
		let onDesc 		= "${onDesc}"//document.getElementById("onDesc").value;
		//alert(onKey);

		var formData = new FormData();
		formData.append('pins'			, pins);
		formData.append('scKey'			, scKey);
		formData.append('onKey'			, onKey);
		formData.append('scStartDate'	, scStartDate);
		formData.append('scEndDate'		, scEndDate);
		formData.append('menu'			, menu);
		formData.append('onDesc'		, onDesc);
		
		const formatter = new Intl.NumberFormat('ko-KR');
		
		$.ajax({
			type:"POST",
			url: "/pin.ajax",
			processData: false,
			contentType: false,
			data: formData,
			beforeSend: function() {
				// AJAX 요청 시작 전에 로딩 상태 표시
				$('#loading').show();
			},
			complete: function() {
				// AJAX 요청이 끝나면 로딩 상태 숨기기
				$('#loading').hide();
			},
			success: function(rtn){
				//let htmlStr= "<li class='media-item'><button class='pin'></button><span class='name'>(주)패밀리유</span><span class='num'>0</span></li>";
				let ul = document.getElementById("pinUl");
				ul.innerHTML = "";
				rtn.pinList.forEach(function(item, index) {
					//console.log('pin');
					let li = document.createElement('li');
					li.className = 'media-item';
					
					let scids = "${scId}";
					let scidSp = scids.split(",");
					//console.log('scid : ', scids);
					
					if(item.pinState == "1"){
						for (let scidsub of scidSp) {
							if (scidsub == item.companiesId) { // 빈 값이 아닌 경우만 처리
								//console.log('Item: ',scidsub,'|', item.companiesId);
								li.className = 'media-item active';
							}
						}
						// li.addEventListener("click", () => fnText(item.companiesId,event));
						li.innerHTML  = "<button class='pin active' onclick='fnPin(event, "+item.companiesId+","+item.pinState+");'></button><span class='name' onContextmenu='fnRightEvent(" + item.companiesId + ", event);' onclick='fnText(" + item.companiesId + ", event);'>"+item.companiesName+"</span><span class='num' onclick='descText(" + item.companiesId + ", event);'>"+formatter.format(item.dbCount)+"</span>";	
					}else{
						for (let scidsub of scidSp) {
							if (scidsub == item.companiesId) { // 빈 값이 아닌 경우만 처리
								//console.log('Item: ',scidsub,'|', item.companiesId);
								li.className = 'media-item active';
							}
						}
						// li.addEventListener("click", () => fnText(item.companiesId,event));
						li.innerHTML  = "<button class='pin' onclick='fnPin(event, "+item.companiesId+","+item.pinState+");'></button><span class='name' onContextmenu='fnRightEvent(" + item.companiesId + ", event);' onclick='fnText(" + item.companiesId + ", event);'>"+item.companiesName+"</span><span class='num' onclick='descText(" + item.companiesId + ", event);'>"+formatter.format(item.dbCount)+"</span>";
					}
					
					ul.appendChild(li); 
					//htmlStr = htmlStr + "<li class='media-item'><button class='pin'></button><span class='name'>"+item.companiesName+"</span><span class='num'>"+item.dbCount+"</span></li>";
				});
				//document.getElementById("pinUl").innerText = htmlStr;
				document.getElementById("dbTotalCnt").textContent = formatter.format(rtn.totalCount);
				mediaList();
			},
			err: function(err){
				console.log("err:", err)
			}, 
		});	
	}
	
	function fnRightEvent(pinId, e){
		event.preventDefault();
		const parentLi = e.target.closest("li");
		let chkValue = [...parentLi.classList];
		if (parentLi) {
			//console.log('Clicked span: ',e.target.textContent);
			//console.log('Parent li classes: ',[...parentLi.classList]);
		}
		
		fnLeftSearchRight(pinId, chkValue);
	}
	
	/* 플로팅 박스 - 광고주별 데이터 들어갈 영역 */
	function descText(companiesId, e){
		e.stopPropagation();
		let scStartDate = document.getElementById("scStartDate").value;
		let scEndDate 	= document.getElementById("scEndDate").value;
		
		var formData = new FormData();
		formData.append('companySeq'	, companiesId);
		formData.append('scStartDate'	, scStartDate);
		formData.append('scEndDate'		, scEndDate);
		
		$.ajax({
			type:"POST",
			url: "/target.ajax",
			processData: false,
			contentType: false,
			data: formData,
			beforeSend: function() {
				$('#loading').show();
			},
			complete: function() {
				$('#loading').hide();
			},
			success: function(rtn){
				const floatingBox = document.querySelector('.floating-box');
				const floatingText = document.querySelector('.float-text');
				floatingText.innerHTML = "";
				floatingBox.style.display = "flex";
				rtn.targetList.forEach(function(item, index) {
					floatingText.innerHTML += "<span class='float-title'>" + item.mediaName + " : </span>" +" <span class='float-media'>" + item.cnt + "</span> / <span class='float-goal-count'>" + item.targetQuantity + "</span></br>";
				});
				
				//floatingText.innerHTML = "매체: <span class='float-media'> + adfasfsdfas + </span> <br />목표수량: <span class='float-goal-count'> + adfasfsdfas + </span> <br />DB수량: <span class='float-db-count'> + adfasfsdfas + </span>";
			},
			err: function(err){
			  console.log("err:", err)
			}, 
		});
		
		
	}
	
	/* 플로팅 박스 닫기 */
	function closeFloatingBox(e){
		const floatingBox = e.target.closest('.floating-box');
		floatingBox.style.display = "none";
	}
	
	function fnPin(e, pinId, pinState){
		e.stopPropagation();
		//console.log('fnPin');
		var selPinId	= pinId;
		var selPinState	= pinState;
		
		data = {
					companiesId 	: selPinId ,
					pinState 		: selPinState
				}

		var formData = new FormData();
		formData.append('companiesId', selPinId);
		formData.append('pinState'	 , selPinState);
		
		$.ajax({
			type:"POST",
			url: "/updatePin.ajax",
			processData: false,
			contentType: false,
			data: formData,
			beforeSend: function() {
				// AJAX 요청 시작 전에 로딩 상태 표시
				$('#loading').show();
			},
			complete: function() {
				// AJAX 요청이 끝나면 로딩 상태 숨기기
				$('#loading').hide();
			},
			success: function(rtn){
				if(rtn.resultData == "10"){
					let ul = document.getElementById("pinUl");
					ul.innerHTML = "";
					
					pinList();
					mediaList();
				}else{
					//alert('관리자에게 문의 바랍니다.');
					layerPopup.classList.add("active");
					layerContent.innerText = "관리자에게 문의 바랍니다.";
					return;
				}
			},
			err: function(err){
			  console.log("err:", err)
			}, 
		});
	}
	
	function fnText(pinId, e){
		const parentLi = e.target.closest("li");
		let chkValue = [...parentLi.classList];
		if (parentLi) {
			//console.log('Clicked span: ',e.target.textContent);
			//console.log('Parent li classes: ',[...parentLi.classList]);
		}
		
		fnLeftSearch(pinId, chkValue);
	}
	
	function init(){
		// 회원관리, 권한관리, 마이페이지 팝업
		const btnSetOption = document.querySelector(".side-section .btn-set-option");
		btnSetOption.addEventListener("click", (e) => {
			const target = e.target.closest(".login-user"); // 클릭된 요소의 가장 가까운 .login-user 요소 찾기
			target.classList.toggle("active");
		});
		
		// 마이페이지 프로필 이미지
		const profileBox = document.querySelector(".mypage-wrap .profile-box");
		const profileImg = document.querySelector(".mypage-wrap .profile-img");
		const btnChangeProfileImage = document.querySelector(
			".mypage-wrap .profile-box + .btn-box"
		);
		
		// 마이페이지 프로필 이미지 등록 및 삭제
		profileBox.addEventListener("click", () => {
			btnChangeProfileImage.classList.add("active");
		});
		
		// document에서 클릭이 발생할 때
		document.addEventListener("click", (e) => {
			if (!profileBox.contains(e.target) && !btnChangeProfileImage.contains(e.target)) {
				btnChangeProfileImage.classList.remove("active");
			}
		});
	
		const btnEdit = document.querySelector(".btn-edit");
		const pwInput = document.querySelector(".pw-box input");
		const pwCheckInput = document.querySelector(".pw-check-box input");
		const helperTexts = document.querySelectorAll(
			".mypage-wrap .popup .content form .helper-text"
		);
	
		const btnSetImage = document.querySelector(".mypage-wrap .btn-set-img");
		const btnDeleteImg = document.querySelector(".mypage-wrap .btn-delete-img");
		btnSetImage.addEventListener("click", () => {
			btnChangeProfileImage.classList.remove("active");
		});
		btnDeleteImg.addEventListener("click", () => {
			profileImg.style.background = "#3f00b2";
			btnChangeProfileImage.classList.remove("active");
		});

		const overlayMypage = document.querySelector(".overlay-mypage");
		const popupMypage = document.querySelector(".popup.popup-mypage");
		
		function openPopupMypage() {
		const loginUser = document.querySelector(".login-user");
	
		loginUser.classList.remove("active");
		popupMypage.classList.add("active");
		overlayMypage.classList.add("active");
		}
		
		const btnOpenMypage = document.querySelector(".btn-open-mypage");
		
		btnOpenMypage.addEventListener("click", openPopupMypage);
		
		// 등록, 수정 팝업
		const registPopup = document.querySelector(".regist-popup");
		const editPopup = document.querySelector(".edit-popup");
		const popup = document.querySelectorAll(".popup");
		const overlay = document.querySelector(".overlay");
		
		let searchItems = document.querySelectorAll('.search-box input');
		const selectItems = document.querySelectorAll('.select-box');
		const allInputs = document.querySelectorAll('.popup input, .popup textarea');
		
		// 팝업 닫기
		document.addEventListener("keydown", (e) => {
			if (e.key === "Escape" || e.keyCode === 27) {
				overlay.classList.remove("active");
				overlayMypage.classList.remove("active");
				popup.forEach((p) => p.classList.remove("active"));
				
				// searchItems.forEach(item => item.value = "");
				selectItems.forEach(item => item.style.display = "none");
				/*
				allInputs.forEach(input => {
				  input.blur();
				  input.value = "";
				});
				*/
			}
		});
	
		const btnClosePopup = document.querySelectorAll(".btn-close-popup, .btn-cancel, .overlay-mypage");
		btnClosePopup.forEach((btn, index) => {
			btn.addEventListener("click", () => {
				overlay.classList.remove("active");
				overlayMypage.classList.remove("active");
				popupMypage.classList.remove("active");
				if(editPopup){
				  editPopup.classList.remove("active");					
				}
				
				// searchItems.forEach(item => item.value = "");
				selectItems.forEach(item => item.style.display = "none");
				/*
				allInputs.forEach(input => {
				  input.blur();
				  input.value = "";
				});
				*/
			});
		});
	
		// 현재 페이지 active
		const currentUrl = window.location.pathname;
		const menuItems = document.querySelectorAll('.menu-item a');

		menuItems.forEach(item => {
			const href = item.getAttribute('href').split('?')[0];

		    if (href === currentUrl) {
		        item.classList.add('active');
		    } else {
		        item.classList.remove('active');
		    }
		});
	}
	
	function mediaList(){
		//console.log('mediaList');
		// 매체 목록 클릭 이벤트
		const mediaItems = document.querySelectorAll(".side-section .media-list .media-item");
		let mediaActiveItem;
		
		mediaItems.forEach((item) => {
			item.addEventListener("click", (e) => {
				e.stopPropagation();
				mediaActiveItem = e.currentTarget;
				mediaActiveItem.classList.toggle("active");
			});
		});
		// Pin 고정 이벤트
		const btnPins = document.querySelectorAll(".pin");
		btnPins.forEach((btn) =>
			btn.addEventListener("click", (e) => {
				e.stopPropagation();
				const target = e.target;
				target.classList.toggle("active"); // active 클래스 토글
				//rearrangeMediaItems(); // 목록 재배치 호출
			})
		);
		
		/*
		// 매체 목록 재배치 함수
		const rearrangeMediaItems = () => {
		const mediaList = document.querySelector(".side-section .media-list");
		const mediaItems = document.querySelectorAll(".side-section .media-item");
		const mediaItemsArray = Array.from(mediaItems);
		// 우선 'pin'의 'active' 상태로 정렬
		const sortedItems = mediaItemsArray.sort((a, b) => {
			// pin이 active인지 아닌지를 먼저 비교
			const aIsPinned = a.querySelector(".pin").classList.contains("active");
			const bIsPinned = b.querySelector(".pin").classList.contains("active");
				if (aIsPinned === bIsPinned) {
					// 'active' 상태가 같으면 텍스트 기반으로 가나다, abc 순으로 정렬
					const aText = a.textContent.trim();
					const bText = b.textContent.trim();
					return aText.localeCompare(bText); // 기본적으로 가나다, abc 순으로 정렬
				}
				return aIsPinned ? -1 : 1; // pin이 active인 항목이 먼저 오도록
			});
			mediaList.innerHTML = ""; // 기존 항목 삭제
			sortedItems.forEach((item) => mediaList.appendChild(item)); // 정렬된 항목을 다시 추가
		};
		rearrangeMediaItems();
		*/
	}
</script>

<script>
	$('.img-box .user-img').each(function() {
		var $img = $(this);
		if ($img.attr('src')) {
			// src 속성이 있으면 상위 요소에서 no-image 클래스 제거
			$img.closest('.img-box').removeClass('no-image');
		} else {
			// src 속성이 없으면 상위 요소에 no-image 클래스 추가
			$img.closest('.img-box').addClass('no-image');
		}
	});
	
	$(document).ajaxStart(function() {
		$(".loading-overlay").show();
	});
	
	$('.logo').on('click', function() {
		let s_grp = '<%= session.getAttribute("s_grp") %>';
		if(s_grp == 'advertiser' || s_grp == 'agency' || s_grp == 'guest'){
			window.location.href = '/db/list?page=1&pageSize=10&onkey=&scStartDate=&scEndDate=&scId=&scKey=&onDesc=&scAdmit='; // 원하는 URL로 이동
		}else{
			window.location.href = '/main'; // 원하는 URL로 이동
		}
		
	});
		
	// AJAX 요청 완료 시 로딩 화면 숨김
	$(document).ajaxStop(function() {
	    $(".loading-overlay").hide();
	});
	
	function fnLogout(){
		$.ajax({
			type:"GET",
			url: "/logout.ajax",
			processData: false,
			contentType: false,
			success: function(rtn){
				if(rtn.resultData == "10"){
					//alert('정상적으로 로그아웃 되었습니다.');
					layerPopup.classList.add("active");
					layerContent.innerText = "로그아웃 되었습니다.";
					
					location.href="/login";
				}else{
					//alert('관리자에게 문의 바랍니다.');
					layerPopup.classList.add("active");
					layerContent.innerText = "관리자 승인이 필요합니다.";
					location.href="/login";
					return;
				}
			},
			err: function(err){
			  console.log("err:", err)
			}, 
		});
	}
</script>

<script>
	function fnUpdate(){
		var id			= document.getElementById("myId").value;
		var memberPw	= document.getElementById("currentPassword").value;
		var permissions	= document.getElementById("newPassword").value;
		
		const currentPassword = document.getElementById("currentPassword").value;

		// 기존 비밀번호
		//const correctCurrentPassword = "aaaa";

		//let isValid = true;

		/*
		if (currentPassword !== correctCurrentPassword) {
			helperTexts[0].style.display = "block";
			return;
		}
		*/

		// 비밀번호 유효성 검사
		if (pwInput.value.trim() === "") {
			pwInput.closest(".input-box").classList.add("active");
			helperTexts[1].style.display = "block";
			return;
		} else if (pwInput.value.length < 8 || pwInput.value.length > 16) {
			pwInput.closest(".input-box").classList.add("active");
			helperTexts[1].textContent = "비밀번호는 8자 이상 16자 이하이어야 합니다.";
			helperTexts[1].style.display = "block";
			return;
		}

		// 비밀번호 확인 유효성 검사
		if (pwCheckInput.value.trim() === "") {
			pwCheckInput.closest(".input-box").classList.add("active");
			helperTexts[2].style.display = "block";
			return;
		} else if (pwInput.value !== pwCheckInput.value) {
			pwCheckInput.closest(".input-box").classList.add("active");
			helperTexts[2].style.display = "block";
			return;
		}

		/*
		if (isValid) {
			helperTexts.forEach((text) => (text.style.display = "none"));
			form.submit();
		}
		*/
		
		data = {
					id : id ,
					memberPw : memberPw ,
					permissions : permissions
				}

		var formData = new FormData();
		formData.append('id'			, id);
		formData.append('memberPw'		, memberPw);
		formData.append('permissions'	, permissions);
		
		const fileInput = document.getElementById('fileInput');
		const file = fileInput.files[0];
		if (file) {
			formData.append("file", file);
		}
		
		console.log('updateMy');
		
		$.ajax({
			type:"POST",
			url: "/member/updateMy.ajax",
			processData: false,
			contentType: false,
			data: formData,
			success: function(rtn){
				if(rtn.resultData == "10"){
					//alert('정상처리 되었습니다.');
					layerPopup.classList.add("active");
					layerContent.innerText = "개인정보가 변경되었습니다.";
				}else if(rtn.resultData == "20"){
					helperTexts[0].style.display = "block";
				}else{
					//alert('관리자에게 문의 바랍니다.');
					layerPopup.classList.add("active");
					layerContent.innerText = "관리자에게 문의 바랍니다.";
					return;
				}
			},
			err: function(err){
			  console.log("err:", err)
			}, 
		});	
	}
	
	function onFileSelected(event) {
		var id			= document.getElementById("myId").value;
		const fileInput = event.target;
		const file = fileInput.files[0]; // 선택된 파일
		
		//console.log(id);

		if (file) {
			/*
			console.log("파일이 선택되었습니다: " + file.name);
			alert("파일이 선택되었습니다: " + file.name);

			// 추가적인 기능을 실행할 수 있습니다.
			// 예: 파일 크기, 유형 검사 등
			console.log("파일 크기: " + file.size + " bytes");
			console.log("파일 유형: " + file.type);
			*/
			
			data = {
						id : id 
					}

			var formData = new FormData();
			formData.append('id', id);
			
			const uploadFileInput = document.getElementById('fileInput');
			const uploadFile = uploadFileInput.files[0];
			if (uploadFile) {
				formData.append("file", uploadFile);
			}
			
			$.ajax({
				type:"POST",
				url: "/member/updateMyImg.ajax",
				processData: false,
				contentType: false,
				data: formData,
				success: function(rtn){
					if(rtn.resultData == "10"){
						//alert('프로필 이미지가 변경 되었습니다.');
						layerPopup.classList.add("active");
						layerContent.innerText = "프로필 이미지가 변경 되었습니다.";
						let time = new Date().getTime();
						let imgurlTemp = rtn.imgUrl;
						imgurlTemp = imgurlTemp + "?time=" + time
						$('.profile-img img').attr('src', imgurlTemp);
					}else if(rtn.resultData == "20"){
						helperTexts[0].style.display = "block";
					}else{
						//alert('관리자에게 문의 바랍니다.');
						layerPopup.classList.add("active");
						layerContent.innerText = "관리자에게 문의 바랍니다.";
						return;
					}
				},
				err: function(err){
				  console.log("err:", err)
				}, 
			});	
		} else {
			console.log("선택된 파일이 없습니다.");
		}
	}
	
</script>
<!-- 
<script src="/js/main.js"></script> -->