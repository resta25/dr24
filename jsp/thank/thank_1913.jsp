<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
* {letter-spacing: -0.04em; box-sizing: border-box; font-family: 'Noto Sans KR', sans-serif;}

body {font-size: 10px;}

:root {
	--color-purple: #9570ff;

	--main-grid: 3em;
	--main-gap: 3.1em;

	--big-font: 4em;
	--medium-font: 2.8em;
	--small-font: 1.6em;
}

#wrap {max-width: 750px; background-color: #fff;}

.color-purple {color: var(--color-purple);}
.big-font {font-size: var(--big-font);}
.medium-font {font-size: var(--medium-font);}
.small-font {font-size: var(--small-font);}

.article-container {padding: 3.2em calc(var(--main-grid) + 1.5em) 6em;}
.article-container .top-logo-img {margin: 0 auto; width: 26em;}

/* 상단 문구 */
.article-container .top-info-section {margin: 3em auto 5em; padding: 5em var(--main-grid); display: grid; gap: 3.5em; text-align: center; border-radius: 3em; border: 0.2em solid #dedede; background-color: #eee;}
.article-container .top-info-section .main-info-title {font-size: var(--big-font); font-weight: 600;}
.article-container .top-info-section .info-section-desc {font-size: var(--medium-font); line-height: 1.25; font-weight: 400;}
.article-container .top-info-section .info-section-desc.strong {font-weight: 600;}
/* article */
.article-container .article-inner {display: grid; gap: calc(var(--main-gap) + 5em);}
.article-container .article {display: grid; gap: calc(var(--main-gap) + 2em); line-height: 1.25; text-align: center;}
.article-container .article .article-num {font-size: 5.5em; font-weight: 700; text-decoration: underline; text-underline-offset: 0.15em; text-decoration-thickness: 0.025em; text-decoration-color: var(--color-purple); color: var(--color-purple);} 
.article-container .article .article-section {display: grid; gap: var(--main-gap);}
.article-container .article .article-section .check-img {margin: 0 auto 0.2em; width: 2.2em;}
.article-container .article .article-section .article-title {font-size: var(--big-font); font-weight: 700;}
/* article table */
.article-container .article .article-section .table {display: flex; flex-direction: column; width: 100%; font-size: var(--medium-font); line-height: 1.25;}
.article-container .article .article-section .table .table-row {display: grid; gap: 0.5em; grid-template-columns: 1fr 1.7fr; justify-content: space-between;}
.article-container .article .article-section .table .table-row.head .table-cell {border-bottom: 0.15em solid #000;}
.article-container .article .article-section .table .table-row .table-cell {padding: 0.8em 0; text-align: left; border-bottom: 0.1em solid #ddd;}
/* card-container */
.article-container .card-container {box-shadow: 0.125em 0.125em 1em 0em rgba(0, 0, 0, 0.1);}
.article-container .card-container .info-card-text {padding: 3.4em calc(var(--main-grid) + 2em); display: flex; gap: 1em; align-items: center; justify-content: space-between; line-height: 1; background-color: #fff;}
.article-container .card-container .info-card-text .info-card-des {font-size: 2.9em; font-weight: 500;}
.article-container .card-container .info-card-text .info-card-button {padding: 0.6em 1.55em 0.9em; font-size: 2.2em; font-weight: 500; border-radius: 0.4em; color: #fff; background-color: #6467e6;}

/* 확인 버튼 */
.new-thanks-confirm-btn {margin: 1.6em auto 0; padding: 0.6em 3.2em 0.7em; display: block; width: 76%; font-size: 3.4em; font-weight: 500; text-align: center; border-radius: 0.7em; color: #fff; background-color: #6467e6;}

@media screen and (max-width: 768px) { 
	body {font-size: 1.25vw;}
}
</style>
<div id="wrap"> 
    <div class="article-container">
        <div class="top-logo-img img-area"><img src="//static.resta.co.kr/event/liting_thanks/logo_top.png"></div>    

        <div class="top-info-section">
            <div class="main-info-title"><span class="color-purple">미니리프팅</span> 신청완료</div>
            <div class="info-section-desc">지금 당장 결정하지 않으셔도 됩니다!<br>혜택이 좋을 때 짧게 상담만 받아보세요!</div>
            <div class="info-section-desc strong">상담원이 배정되어<br>고객님께 곧 전화드릴 예정입니다.</div>
            <div class="info-section-desc">상담 미 완료시 혜택이 취소 될 수 있습니다.</div>
        </div>

        <div class="article-inner">
            <!-- article-01 -->
            <article class="article">
                <!-- section-01 -->
                <section class="article-section">
                    <div class="article-num">01</div>
                    <div class="article-title">왜 많은 사람들이<br>미니리프팅에 열광할까요?</div>
                    <div class="medium-font">'리프팅'을 고민하다 보면 누구나 한 번쯤은<br>“절개는 부담스럽고,실리프팅은 아쉬워” 라는<br>생각을 하게 됩니다.</div>
                    <div class="medium-font">이런 고객의 고민을 해결해주는 것이<br>바로 <strong>미니리프팅</strong>입니다.</div>
                </section>
                <!-- section-02 -->
                <section class="article-section">
                    <strong class="medium-font"><div class="check-img img-area"><img src="//static.resta.co.kr/event/liting_thanks/check_01.png"></div>안면거상과 실리프팅의 단점을<br>모두 보완한 선택</strong>
                    <div class="table">
                        <div class="table-row head">
                            <div class="table-cell">시술명</div>
                            <div class="table-cell">단점</div>
                        </div>
                        <div class="table-row">
                            <div class="table-cell"><strong>안면거상술</strong></div>
                            <div class="table-cell">긴 회복 기간, 큰 절개로 인한 흉터,<br>높은 비용</div>
                        </div>
                        <div class="table-row">
                            <div class="table-cell"><strong>실리프팅</strong></div>
                            <div class="table-cell">효과/지속 기간이 짧고,<br>이물감 · 당김감 등 불편감 존재</div>
                        </div>
                    </div>
                </section>
                <!-- section-03 -->
                <section class="article-section">
                    <div class="big-font"><strong>미니리프팅 <span class="color-purple">수술방법</span></strong></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/liting_thanks/event_main_01.png"></div>    
                    <div class="small-font">※ 수술 방법과 절개 유무 &amp; 범위는 환자의 피부 처짐 및 주름 정도에 따라 달라질 수 있습니다.</div>
                </section>
                <!-- section-04 -->
                <section class="article-section">
                    <div class="big-font"><strong>그래서 미니리프팅이<br>사랑받는 이유</strong></div>
                    <div class="img-area"><img src="//static.resta.co.kr/event/liting_thanks/event_main_02.png"></div>    
                </section>
                <!-- section-05 -->
                <section class="article-section">
                    <div class="medium-font">더 이상 수술 부담 없이,<br>자연스럽고 티 나지 않게 젊어질 수 있는 방법.</div>
                    <div class="big-font">그래서 수많은 고객들이<br><strong>첫 리프팅으로 <span class="color-purple">‘미니리프팅’</span>을<br>선택합니다.</strong></div>
                </section>
            </article>

            <!-- article-02 -->
            <article class="article">
                <div class="article-num">02</div>
                <div class="big-font"><strong>리팅을 만나고 변화된 사람들을<br>확인해보세요!</strong></div>
                <a href="https://tampage.co.kr/7690/S5920?media=2" target="_top" class="card-container"> 
                    <div class="img-area"><img src="//static.resta.co.kr/event/liting_thanks/thank_img_03.jpg"></div>
                    <div class="info-card-text">
                        <div class="info-card-des">리프팅 후, 수술 전후 사진</div>
                        <div class="info-card-button">바로가기</div>
                    </div>
                </a>
            </article>

            <!-- article-03 -->
            <article class="article">
                <div class="article-num">03</div>
                <div class="big-font"><strong>4,000개가 넘는 후기가<br>증명합니다!</strong></div>
                <a href="https://m.place.naver.com/hospital/38673363/review/visitor" target="_top" class="card-container"> 
                    <div class="img-area"><img src="//static.resta.co.kr/event/liting_thanks/thank_img_04.jpg"></div>
                    <div class="info-card-text">
                        <div class="info-card-des">리팅성형외과 네이버 후기</div>
                        <div class="info-card-button">바로가기</div>
                    </div>
                </a>

                <div class="big-font">지금 신청하신 상담은 <strong>고객님에게</strong><br><strong class="color-purple">가장 맞는 리프팅 방법</strong>을<br>전문적으로 안내드리는 과정입니다.</div>
                <div class="medium-font">전화를 꼭 받아주세요.<br>혜택 적용과 정확한 안내를 위해<br>상담이 필요합니다.</div>
            </article>
        </div>

        <!-- <a href="/4907/l8c-p2mw49C0w3T9MmPwgQ?media=3"  target="_top" class="new-thanks-confirm-btn">확인</a> -->
		<p class="btn-group"><a href="#" onClick="fnHisBack();" class="btn btn_confirm new-thanks-confirm-btn">확인</a></p>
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