<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
.txt{padding:6% 0 2% 3%; font-size:120%; color:#ff002c; font-weight: 400;}
.mx-md {margin: 0 4.6%;}
.mw-500 {max-width: 500px; margin: 0 auto;}
.inner { background-color: #fff; text-align: center;}
#wrap {background: url('//static.resta.co.kr/event/v_${eventSeq}/bg_01.jpg') no-repeat top center / 100% 100%;}

.top-container .img-area:nth-child(2) {margin: 3% 4.6% 0; padding: 4.2% 8.9% 1.5%; background: #fff; border-radius: 10px 10px 0 0;}
.bottom-container {background-color: #fff; padding: 5.4% 4.6%; box-sizing: border-box;}

.subscribe-wrap {background: #eaeaea; padding: 3.5% 4% 4.3%; border-radius: 20px;}
.subscribe-wrap .sub-txt {display: block; text-align: center; font-size: 230%; font-weight: 700;}
.subscribe-wrap .img-area {width: 45%; margin: 0 auto;}
.subscribe {height: 200px; max-height: 45vh; overflow: hidden; margin-top: 3%; padding: 0;}
.subscribe .content {padding: 0.7em 0.7em; display: flex; align-items: center; margin: 1% 0; justify-content: space-around; font-weight: 400; border-bottom: none;}
.subscribe .content > div {padding: 0; width: 33%; text-align: center;}
.subscribe .content > div.name {width: 17%; margin-right: 0;}
.subscribe .content > div.add1, .subscribe .content > div.add2, .subscribe .content > div.add3, .subscribe .content > div.add1 {width: 33%; margin-right: 0;}
.subscribe .content > div:last-child {margin-right: 0;}
.subscribe .content .add1 {width: 15%;}
.subscribe .content .text { text-align: center; background: #10baa3; width: 15%; padding: 0.2em 0.2em; color: #fff; border-radius: 999px;}
.yellow-bg { background-color: #10baa3 !important;}

/* 이미지 배경색 */

/* .form .formContents{padding:2% 6% 3%; background: url(""); background-size: 100%;} */
.form {margin: 0 4.6% 6%; padding-bottom: 3%; border-radius: 0 0 10px 10px;}
.form .formContents .table_box.rowBorder{width:94%;}
.form .formContents .table_box.rowBorder tr td{padding:4% 3%; height:auto; border-color:#000;}
.form .formContents .table_box.rowBorder tr td:last-child{border-width:1px 1px 1px 1px !important;}
.form .formContents .table_box.rowBorder tr td:nth-of-type(2){width:14px; border-width:0 0 0 0; background-color:transparent; padding:0;}

.form .formContents .table_box.rowBorder tr td input{font-size:120%;}
.form .formContents .table_box.rowBorder tr td input::placeholder{color:#ff002c; padding:0 2% 0;}

/* 설문 박스 */
.form .question_box{display: flex; align-items: center; text-align:center; font-size: 20px; margin: 1% 3%; padding: 3% 4%; border: 1px solid #000; background-color: #fff;}
.form .question_box .question{width: 31%; text-align: left; color:#ff002c;}
.form .question_box .q_select{display: flex; align-items: center; flex-wrap: wrap; margin-left: 2%; width: 85%; text-align: left;}
.form .question_box .q_select label{margin-right: 5%; vertical-align: middle; color:#ff002c;}
.form .question_box .q_select label:last-child{margin-right: 0;}

.form input[type="radio"] + span:before{border:2px solid #ff002c;}
.form input[type="checkbox"] + span:before{border-color:#f00;}
.form .submit{position: relative; animation: pulsating 0.8s linear infinite; -webkit-animation: pulsating 0.8s linear infinite;}

/* 설문 결과 박스(예상비용) */
.result_box{width:94%; margin:0 auto; padding:3%; box-sizing:border-box; border:1px solid #000; background-color: #fff;}
.result_box .result_vals{margin-bottom:3%; padding: 6% 7%; font-size: 38px; font-weight: 600; background-color:#fffcd2; border:inherit;}
.result_box .result_vals li {display: flex; justify-content: space-between; letter-spacing: -2px; color: #292929;}
.result_box .result_vals li:not(:last-child){margin-bottom: 3%;}

.result_box .result_vals>li{position: relative;}
.result_box .result_vals .output{text-align:right;}
.result_box .result_vals .output::after{ display: block; content: ""; position: absolute; top: 50%; left: 54%; transform: translateY(-50%); width: 2px; height: 50%; background-color: #000; animation: blink-effect 1s step-end infinite;}

@media screen and (max-width: 500px){
    .txt{font-size: 3.5vw;}

	.form .question_box .question{width:30%;}
	.form .question_box, .formGroup input{font-size: 3.5vw;}
    .form .question_box .q_select label{margin:2%;} 

    .result_box .result_vals li{font-size: 4vw;}

    .result_box .result_vals .output::after{height: 80%;}
    .subscribe .content .text {width: 23%;}
}

@media screen and (max-width: 415px){
}

@media screen and (max-width: 375px){
}
/* 버튼 효과 */
@keyframes pulsating {
	0% {transform: scale(1);}
	50% {transform: scale(0.95);}
	100% {transform: scale(1);}
}
/* 커서 깜빡임 효과 */
@keyframes blink-effect {
    50% {opacity: 0;}
}
</style>
<!------------ 광고주명 없는 랜딩입니다. 복사시 주의 !!! ---------->
<div id="wrap"> 
    <div class="container top-container">
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_01.gif"></div>   
        <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_02.png"></div>
	</div>

    <div class="form">
        <form id="form-1" method="POST" accept-charset="utf-8">

        <div class="formContents"> 
			<div class="description">
                <p id="event-period">이벤트 기간 :  <?=date("Y년 m월 01일")." ~ ".date("Y년 m월 t일 까지")?></p>
				<div class="ad_txt">안심하세요! 본원 에서는 고객님의 소중한 개인정보를 <br>상담 외 어떠한 목적으로도 사용하지 않습니다.</div>        
			</div>

			<div class="txt">※ 빨간 글씨 칸은 필수로 입력해 주세요.</div>

            <div class="question_box">
                <div class="question">연령 :</div>
                <div class="q_select">
                    <label><input type="radio" name="tadd1" value="20대" data-output="#output1"><span>20대</span></label>
                    <label><input type="radio" name="tadd1" value="30대" data-output="#output1"><span>30대</span></label>
                    <label><input type="radio" name="tadd1" value="40대" data-output="#output1"><span>40대</span></label>
                    <label><input type="radio" name="tadd1" value="50대" data-output="#output1"><span>50대</span></label>
                    <label><input type="radio" name="tadd1" value="60대 이상" data-output="#output1"><span>60대 이상</span></label>
                </div>
            </div>

            <div class="question_box">
                <div class="question">고민 부위 :</div>
                <div class="q_select">
                    <label><input type="radio" name="tadd2" value="이마" data-output="#output2"><span>이마</span></label>
                    <label><input type="radio" name="tadd2" value="헤어라인" data-output="#output2"><span>헤어라인</span></label>
                    <label><input type="radio" name="tadd2" value="정수리" data-output="#output2"><span>정수리</span></label>
                    <label><input type="radio" name="tadd2" value="가르마" data-output="#output2"><span>가르마</span></label>
                    <label><input type="radio" name="tadd2" value="기타" data-output="#output2"><span>기타</span></label>
                </div>
            </div>           

            <div class="result_box">
                <ul class="result_vals">
                    <li>
                        <span class="result_subtitle">예상비용 :</span>
                        <span class="output">원</span>
                    </li>
                </ul>   
            </div>            

            <div class="formGroup">
				<div class="table_box rowBorder noHaveLabel">
                    <table>
						<tr>
							<td><input type="text" name="name" id="name" class="inp" required autocomplete="off" placeholder="이름"/></td>
                            <td></td>
							<td><input type="tel" name="phone" id="phone" class="inp" required autocomplete="off" maxlength="11" placeholder="전화번호" /></td>
						</tr>                     
					</table>
				</div>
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
                    <li>개인정보 수집 및 이용목적 : ${resVo.agent}에서 ${resVo.objectName} 상담활용(문자)</li>
                    <li>개인정보 보유 및 이용기간 : 수집일로부터 6개월 (고객 동의 철회시 지체없이 파기)</li>
                </ol><br/>
                <h3>개인정보 취급 위탁</h3>
                <ol>
                    <li>개인정보 취급 위탁을 받는자 : (주)리스타</li>
                    <li>개인정보 취급 위탁을 하는 업무의 내용 : 고객정보 저장 및 서버관리</li>
                    <li class="desc">*상기 동의를 거부할 권리가 있으나, 수집 및 이용에 동의하지 않을 경우 ${resVo.objectName} 상담 및 이벤트 참여가 불가능합니다.</li>
                </ol>
			</div>	
			<div class="submit"><input type="image" onclick="fnForm('form-1')" value="" src="//static.resta.co.kr/event/v_${eventSeq}/btn_newSb.png" /></div>
			<div class="description">
				<span id="target">대상 : ${resVo.target}</span>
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

    <div class="container bottom-container">
        <div class="subscribe-wrap">
            <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/event_main_03.png"></div>
            <div class="subscribe" data-limit=""></div>
        </div>
    </div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/notice.jpg"></div>
    <div class="img-area"><img src="//static.resta.co.kr/event/v_${eventSeq}/footer.jpg"></div>
</div>
<!--공통_script start --><script src="/js/form-event.js"></script><!--공통_script end-->
<script> 
    $(document).ready(function () {
		//드래그, 우클릭 방지
		blockSourceView();
		initDate();
        getComment(`${eventSeq}`); // 댓글 관련 함수
	});

    // Comment Start
    function returnComment(resultData, meoreData){
		$('.subscribe').each(function(idx,obj) {
			var data = resultData;
			
			for(v in resultData) {
				var statusText = Math.random() < 0.5 ? '신청완료' : '신청완료'; // 랜덤으로 '접수중' 또는 '접수완료' 선택
				var backgroundClass = statusText === '신청완료' ? 'yellow-bg' : ''; // '접수완료'일 경우에만 클래스 추가
				var html  = '<div class="content" data-id="'+ data[v].seq +'">';
					html += '	<div class="name">'+ data[v].name +'</div>';
					html += '	<div class="add1">'+ data[v].add2 +'</div>';
					html += '   <div class="text ' + backgroundClass + '">' + statusText + '</div>'; // 랜덤 텍스트 및 클래스 적용
					html += '	<div class="date">'+ data[v].regDate +'</div>';
					html += '</div>';
				$(obj).append(html);
			}
		});
	}

    // setInterval(function(){
    //     $('.subscribe .content:first').slideUp(function(){
    //         $(this).show().parent().append(this)
    //     })
    // },2000);

   // 선택 값 출력
    function displayChecked(name, outputSelector) {
        const checkboxes = $('input[name="${name}"]');
        const checkedValues = checkboxes.filter(':checked').map(function() {
            return this.value;
        }).get();

        let output = '';
        for (let i = 0; i < checkedValues.length; i++) {
            output += checkedValues[i];
            if (i < checkedValues.length - 1) {
                output += ', ';
                // 한 줄에 두 단어 이상일 경우 줄바꿈
                if ((i + 1) % 3 === 0 && checkedValues.length > 2) {
                    output += '<br>';
                }
            }
        }
        $(outputSelector).html(output);
    }
    $('input[name^="tadd"]').on('click', function() {
        const name = $(this).attr('name');
        const outputSelector = "#" + name.replace('[]', '') + "-output";
        displayChecked(name, outputSelector);
    });


    function fnForm(formId){
        /* form 자동 처리 방지 */
        event.preventDefault();
        /* form id로 proc */
	    let procForm = document.getElementById(formId);
	
        let selectedRadio1 = procForm.querySelector(`input[name="tadd1"]:checked`);
        if (!selectedRadio1) {
            alert("설문1 항목을 선택해주세요.");
            return;
        } else {
            procForm.querySelector("input[name='add1']").value = selectedRadio1.value;
        }
        
        let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`);
        if (!selectedRadio2) {
            alert("설문2 항목을 선택해주세요.");
            return;
        } else {
            procForm.querySelector("input[name='add2']").value = selectedRadio2.value;
        }

        /*
        let selectedRadio2 = procForm.querySelector(`input[name="tadd2"]:checked`).value;
        procForm.querySelector("input[name='add2']").value = selectedRadio2;
        
        let selectedRadio3 = procForm.querySelector(`input[name="tadd3"]:checked`).value;
        procForm.querySelector("input[name='add3']").value = selectedRadio3;
        */
        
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