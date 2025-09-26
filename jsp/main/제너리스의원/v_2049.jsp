<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
#wrap {font-family: 'noto serif'; background: #fff;} 
.form {background: #feeaff;}

/* 상단 비디오 */
.video-box {position: relative;}
#location {width: 80%; position: absolute; bottom: 30%; left: 50%; transform: translateX(-50%); border-radius: 1em; border: 4px solid #fff;}

.form_inner {padding: 5%; padding-top: 0;}
/* 설문 영역 */
.q_select {display: flex; flex-flow: row wrap; gap: 2%; width: 80%; margin: 0 auto;}
.q_select label {width: 49%; margin-bottom: 2%;}
.q_select label img {width: 100%;}

/* db영역 */
.formGroup {background: #ff4f75; padding: 5%; border-radius: 1em; margin-top: 5%;}
.select_box {background-color: #ffffff; border: 3px solid #ffe0f0; border-radius: 0.8em; padding: 1.4em 0; text-align: center; margin-bottom: 2%;}
.select_box select {font-size: 150%; appearance: none; border: none; text-align: center; width: 85%; background-image: url("//static.resta.co.kr/event/v_${eventSeq}/img_triangle.png"); background-size: 0.7em; background-repeat: no-repeat; background-position: right 20px center; color: #ff4f75; font-weight: 700;}
.form .user-box {}
.form .user-box input {background-color: #ffffff; border: 3px solid #ffe0f0; border-radius: 0.8em; padding: 1em 0; text-align: center; font-size: 150%; margin-bottom: 2%;}

/* 개인정보 처리방침 */
.form .agBox {color: #fff;}
.form input[type="checkbox"] + span:after, .form input[type="radio"] + span:after {border-color: #fff;}

/* submit */
.form .submit {width: 75%; margin: 0 auto;}
.form .submit input[type="image"] {width: 100%;}

.form .description {color: #fff;}

/* 실시간 신청 현황 */
.subscribe_container {background: #feeaff; padding: 0 2.5rem 3.5625rem;}
.subscribe_container .img-area {width: 40%; margin: 3% auto;}
.subscribe {height: 250px; overflow: hidden; padding: 1.875rem; background: #fff; border-radius: 0.8em; }
.subscribe_bg {background-color:#1c1c34 ;}
.subscribe .content {display: flex; justify-content: space-between; padding: 0; padding-bottom: 0.75rem; border-bottom: none; text-align: center;}
.subscribe .content > div {font-size: 1rem; display: flex; align-items: center; justify-content: center; width: max-content;}
.subscribe .content .date {}
.subscribe .content .name {}
.subscribe .content .state {background: #f300ff; color: #fff; padding: 0.1em 1em;  text-align: center; border-radius: 0.2em;}

@media screen and (max-width: 430px){
    .select_box select {font-size: 120%; background-size: 0.6em;}
    .form .user-box input {font-size: 120%;}
    .subscribe {padding: 1em;}
    .subscribe .content > div {font-size: 0.7em; padding: 0;}
    .subscribe .content .state {padding: 0.1em 1em;}
}
</style>
<div id="wrap"> 
    <div class="video-box">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.jpg"></div>
        <video id="location" playsinline loop autoplay muted src="//static.resta.co.kr/event/v_${eventSeq}/video_01.mp4" type="video/mp4"></video>
        <script>setTimeout(function(){ $('#location').trigger('play'); },500);</script>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.jpg"></div>
    
    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8"> 

        <div class="form_inner">
            <div class="question_box">
                <div class="q_select">
                    <label><input type="checkbox" name="tadd1[]" value="아쿠아필 9,900원~"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_05_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="겨드랑이 제모 1회 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_01_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="주름 보톡스 9,900원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_02_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="사각턱 보톡스 15,000원~"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_03_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="프리미엄 윤곽주사 1부위 (4cc) 9,900원~"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_04_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="피코토닝 25,000원~"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_07_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="슈링크 유니버스 100샷 39,000원~"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_08_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="턱끝 필러 1cc 59,000원~"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_06_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="리쥬란힐러2cc 179,000원"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_09_off.png"></label>
                    <label><input type="checkbox" name="tadd1[]" value="울쎄라 100샷 249,000원~"><img src="//static.resta.co.kr/event/v_${eventSeq}/select_10_off.png"></label>
                </div>
            </div>
			<div class="formGroup">
                <div class="select_box">
                    <select class="select_q" name="tadd2" required>
                        <option value="" disabled selected>희망 지점을 선택해주세요</option>
                        <option value="광명 본점">광명 본점</option>
                        <option value="천호점">천호점</option>
                        <option value="연신내점">연신내점</option>
                        <option value="부천점">부천점</option>
                        <option value="남양주 다산점">남양주 다산점</option>
                        <option value="일산점">일산점</option>
                    </select>
                </div>


                <div class="user-box">
                    <input type="text" name="name" id="name" class="inp" required value="" autocomplete="off" placeholder="이름을 입력해주세요">
                    <input type="tel" name="phone" id="phone" class="inp" value="" required="" autocomplete="off" maxlength="11" placeholder="연락처를 입력해주세요">
                </div>

                <div class="agBox">
                    <label><input name="agBox" type="checkbox"><span>개인정보 수집 및 이용에 관한 내용을 확인하고 동의함</span></label> <a href="#" class="btn-agreement">[자세히 보기]</a>
                </div>
                <div class="agreement">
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

                <div class="submit"><input type="image" onclick="fnForm('form-1');" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png"></div>

                <div class="description">
                    <p id="event-period"></p>
                    <div class="ad_txt">안심하세요! 본 페이지에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>
                    <span class="target">대상 : ${resVo.target}</span>
                </div>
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

    <div class="subscribe_container">
        <div class="subscribe" data-limit="10"></div>
    </div>

    <div class="container">
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.png"></div> -->
		<!-- <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div> -->
    </div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script>
	$(document).ready(function(){
        initDate();/* 기간항목 start */
        blockSourceView();//드래그, 우클릭 방지
        getComment(`${eventSeq}`);
    });

    function returnComment(resultData, meoreData){
        $('.subscribe').each(function(idx,obj) {
            var data = resultData;
            
            for(v in resultData) {
                var html  = '<div class="content" data-id="'+ data[v].seq +'">';
                    html += '	<div class="date">'+ data[v].regDate +'</div>';
                    html += '	<div class="name">'+ data[v].name + '님이 체험가 혜택을 받았어요' +'</div>';
                    html += '	<div class="state">'+ '신청완료' +'</div>';
                    html += '</div>';
                
                $(obj).append(html);
            }
        });
    }

    setInterval(function(){
        $('.subscribe .content:first').slideUp(function(){
            $(this).show().parent().append(this)
        })
    },2000);
	
	// 설문 클릭시 on/off
	$('input[name="tadd1[]"]').on('click', function() {
		const $img = $(this).siblings('img');
		const src = $img.attr('src');

		if ($(this).is(':checked')) {
			// 체크되었으면 _off → _on
			$img.attr('src', src.replace('_off', '_on'));
		} else {
			// 체크 해제되었으면 _on → _off
			$img.attr('src', src.replace('_on', '_off'));
		}
	});

    $(function() {
        let checkedValues = [];

        $('input[name="tadd1[]"]').on('change', function() {
            const $img = $(this).siblings('img');
            const src = $img.attr('src');

            // 체크된 항목들을 배열로 저장
            checkedValues = $('input[name="tadd1[]"]:checked').map(function() {
                return $(this).val();
            }).get();

            // 선택 항목이 5개 초과된 경우
            if (checkedValues.length > 5) {
                alert("최대 5개만 선택 가능합니다.");
                // 현재 선택을 취소
                $(this).prop('checked', false);
                $img.attr('src', src.replace('_on', '_off'));
            }
        });
    });

	function fnForm(formId){
		/* form 자동 처리 방지 */
		event.preventDefault();
		
		/* form id로 proc */
		let procForm = document.getElementById(formId);

        let checkedValues;
		checkedValues = $('#' + formId + ' input[name="tadd1[]"]:checked').map(function() {
			return $(this).val();
		}).get();
		
		if (!checkedValues.length >= 1) {
			alert("설문 항목을 선택해주세요.");
			return;
		} else {
			procForm.querySelector("input[name='add1']").value = checkedValues;
            console.log(checkedValues)
		}

        let selectedRadio1 = procForm.querySelector('select[name="tadd2"] option:checked');
        if (!selectedRadio1) {
            alert("희망지점을 선택해주세요.");
            return;
        } else {
            procForm.querySelector("input[name='add2']").value = selectedRadio1.value;
        }
		
		// 필수값 체크 항목
		var required = {
			'name': '이름'
			// ,'age': '나이'
			,'phone': '전화번호'
			,'add1': '설문1'
			,'add2': '설문2'
			// ,'add3': '설문3'
			,'agBox': '개인정보'
		};
		
		validateForm(procForm, required);
	}
</script>