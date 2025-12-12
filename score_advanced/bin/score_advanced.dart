import 'dart:io';
import 'package:score_advanced/score_advanced.dart';


// void main(List<String> arguments) {}
Future<void> main() async { // 동기 : void main() {
  //프로그램의 시작점

  List<StudentScore> students = 
      await loadStudentDataAsync('student.txt'); // 동기 :   List<StudentScore> students = loadStudentDat('student.txt');
  //loadStudentData('student.txt') = student.txt 파일을 읽어서 
  // 학생들 정보를 StudentScore 객체로 만들어 리스트 상자에 담아서 돌려준다

  if (students.isEmpty) {
    print("학생 데이터가 없습니다. student.txt 파일을 확인 해 주세요.");
    return;
  }

  StudentScore? selected;
  // StudentScore? = 학생 한명을 가리키는 변수인데 아직 null 일 수 있다는 뜻
  // selected = 사용자가 고른 학생을 여기에 넣을거야. 지금은 null 상태

  while (true) { // break; 만나기 까지 true이면 계속해서 반복해
    print("메뉴를 선택하세요:");
    print("1. 우수생 출력");
    print("2. 전체 평균 점수 출력");
    print("3. 종료");

    stdout.write("입력: "); // print와 비슷하지만 줄바꿈 없이 글자만 찍어줘서 바로 옆에 커서가 붙음
    String? input = stdin.readLineSync();
    // stdin.readLineSync() = 키보드로 입력할 때 까지 기다렸다가 그 글자를 문자열로 가져옴
    // String? input = 글자열을 담는 상자.
    // ? = null이 들어올 수도 있다는 뜻.
    if (input == '1'){ // 사용자가 '1'을 입력 했다면 우수생 출력 기능을 실행한다는 뜻
      StudentScore? top = findTopStudent(students);
      // 만들어진 findTopStudent 함수에 students 리스트를 넘겨서 우수생 1명을 받아온다
      // 못 찾으면 null, 찾으면 StudentScore 객체

      if (top == null) { // top 이 null 이면 학생 데이터가 없다
        print("학생 데이터가 없습니다."); // if 조건이 참일 때 실행
      } else { // top이 null이 아니라면, if 조건이 거짓일 때 실행
          double avg = top.score.toDouble(); 
          // double avg = avg 라는 이름의 실수형 숫자 상자
          // top.score.toDouble() = top이라는 학생 객체 안에 score라는 값을 실수로 바꾼다는 뜻
          print("우수생 : ${top.name} (평균 점수 : ${avg.toStringAsFixed(1)})");
      }
    } else if (input == '2') { // 사용자가 '2'를 입력 했다면
      double avg = calculateOverallAverage(students);
      // calculateOverallAverage(students) 함수로 전체 평균점수를 구함
      print("전체 평균 점수 : ${avg.toStringAsFixed(1)}");
      // toStringAsFixed(1) = 실수를 소수점 1자리까지 보여줌
    } else if (input == '3') { // 사용자가 '3'을 입력 했다면
      print("프로그램 종료 합니다."); // 종료메세지를 보여주고
      break; // while 반복문 종료
    } else { // 1,2,3이 아닌 다른 걸 입력한다면, 아래 코드 실행
      print("잘못된 입력입니다. 1, 2, 3 중에서 선택 해 주세요.");
    }
  }
}

    // String name = stdin.readLineSync()!;
    // stdin.readLineSync()! 사용자가 키보드로 입력한 한 줄 읽어옴
    // 위 값을 String name에 담음

    // for (var s in students) {
      // if (s.name == name)
      // if (s.name == name) {
        // s.name = 지금 보고 있는 학생의 이름
        // name = 사용자가 입력한 이름
        // == 두 값이 같아야 한다는 뜻
        // selected = s; // 찾은 학생 s를 위의 selected 변수에 저장
        // break; // for 반복문 종료
      // }
    // }

    // if (selected != null) { // 학생 찾았니? 라는 질문, 참이라면 break 실행
      // break; // while 반복문 종료
    // } else { // 만약 학생을 못 찾았다면
      // print("잘못 된 학생 이름을 입력하셨습니다. 다시 입력 해주세요.");
    // }

    // for (var s in students) {
    //   s.showInfo();
    // }

    // print('학생 성적 프로그램 시작!');
    // StudentScore s = StudentScore('홍길동', 90);
    // // StudentScore() = 학생이라는 객체 만들기
    // // 홍길동이라는 학생을 만들고 s 라는 변수에 넣어둔다.
    // s.showInfo(); // s의 정보를 출력해라.
  // }
  // print('선택한 학생의 정보 입니다:');
  // selected!.showInfo();
  // selected 변수 안에는 사용자가 입력한 이름에 해당하는 학생객체가 들어있음
  // showInfo() = StudentScore에 정의한 메서드
  // selected의 타입이 StudentScore? 라서 ! 쓰는게 안전
  // ! = 여기까지 코드가 온 시점에서는 selected가 null이 아니라는 걸 확신한다는 뜻

  // String resultText = '이름: ${selected!.name}, 점수: ${selected!.score}';
  // String resultText = resultText 라는 이름의 문자열 변수 만들기
  // selected = while 문에서 찾아낸 학생 객체
  // selected!.name = 그 학생의 이름
  // ! = 여기까지 코드가 온 시점에서는 selected가 null이 아니라는 걸 확신한다는 뜻
  // ${} = 문자열 안에 끼워넣기
  // await saveResults('result.txt', resultText); // 동기 : saveResults('result.txt', resultText);
  // result.txt라는 파일에 resultText에 담긴 내용을 저장해줘
// }