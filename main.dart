import 'dart:io'; // File 클래스를 사용하여 파일을 읽는 라이브러리

class Score {
  // 설계도 = Score 라는 설계도를 만들꺼야
  int score = 0; // 정수형 score 저장 상자 = 점수 시작은 0점
  Score(this.score); // 생성자 = 스코어를 새로 만들 때 어떤 점수로 만들지

  void showInfo() {
    // 메서드 함수 = 점수를 화면에 보여줘
    print('점수: $score'); // $score = score 상자 안에 있는 점수
  }
}

class StudentScore extends Score {
  // 상속 = StudentScore는 Score를 상속 받아서 점수 기능을 그대로 갖는다
  String name = ''; // 글자형 name 저장 상자 = 이름은 빈 칸
  StudentScore(this.name, int score) : super(score);
  //this.name = StudentScore를 만들 때, 첫 번째 값은 name 상자에 넣겠다는 뜻
  // super(score) = 두 번째 값은 부모 클래스의 Score에 전달 해준다

  @override //부모에게 물려받은 함수를 재정의 하겠다
  void showInfo() {
    // 재정의한 것을 화면에 보여줘
    print('이름: $name, 점수: $score');
  }
}

// List<StudentScore> = 학생들을 여러명 담고 있는 리스트 상자
// 이 함수가 일을 다 끝낸 뒤에 return해 줄 값의 종류(타입)
Future<List<StudentScore>> loadStudentDataAsync( // 동기 : List<StudentScore> loadStudentData(

  // loadStudentData = 학생 데이터 불러오기,
  String filepath,
) async { // 동기 : async 제거
  // filepath라는 이름의 문자열
  File file = File(filepath); //File = 파일을 다룰 수 있게 해주는 타입(도구)
  //File(filepath) = filepath에 들어가 있는 글자를 보고
  //그 위치에 있는 파일을 가리키는 객체를 만든다.
  //file = 그 파일 객체를 담을 변수 이름
  List<String> lines = await file.readAsLines(); // 동기 : List<String> lines = file.readAsLinesSync();
  // readAsLinesSync = 파일 내용을 "한줄씩" 읽어서 각각을 "문자열"로 만들어 문자열을 리스트로 돌려준다.
  // List<String> = 문자열을 여러개 담을 수 있는 리스트 상자
  // lines = 파일의 각 줄을 하나씩 담고 있는 종이 묶음
  List<StudentScore> students = []; // []; = 비어있는 students 리스트 상자
  // List<StudentScore> = StudentScore 객체를 여러명 담는 리스트 상자
  for (var line in lines) {
    //for(반복문) = 반복 해서 실행해
    // var line in lines = lines 리스트 안에 있는 문자열들을 하나씩 꺼내서 line 변수에 담아준다.
    List<String> parts = line.split(',');
    // split(',') = ,(쉼표)를 기준으로 문자열을 잘라서 조각을 여러개로 나눈다.
    String name = parts[0]; //인덱스 첫 번째 = 이름
    // 이 줄에서 이름 부분을 꺼내서 name 상자에 담아라
    int score = int.parse(parts[1]); // 인덱스 두 번째 = 아직 문자열
    // int.parse(parts[1]) = 문자열을 숫자로 바꿔줘 라는 함수
    students.add(StudentScore(name, score));
    //StudentScore(name, score) = 새 학생 객체 만들기
    //students.add = 방금 만든 학생을 students 리스트에 추가
  }
  return students; // 함수 밖으로 students 리스트를 내보내겠다는 뜻
}

Future<void> saveResults(String filepath, String content) async { // 동기 : void saveResults(String filepath, String content) {
  // saveResults = 결과를 저장한다라는 기능의 함수
  // filepath = 어디에 저장할지 (파일이름/경로)
  // content = 무엇을 저장할지 (내용)
  try { // 이 안에 있는 코드를 실행 해봐, 그리고 문제 생기면 잡아야돼
    final file = File(filepath);
    // File(filepath) = filepath에 적힌 경로/이름을 가진 파일을 가리키는 객체 생성
    // 예) File('result.txt) -> "result.txt"라는 파일을 가리키는 도구 만들기
    // final = 한 번 값이 정해지는 다시는 못 바꿈, "file" 이라는 변수는 딱 한번만 만든다는 뜻
    await file.writeAsString(content); // 동기 : file.writeAsStringSync(content);
    // writeAsStringSync = 문자(글자)를 파일에 쓰는 기능의 함수
    // (content) = 실제로 파일에 들어갈 문자열, 예) "이름: 홍길동, 점수: 90"
    print("저장이 완료되었습니다."); // 저장에 성공한 경우
  } catch (e) { // 만약 try 안에서 문제가 생기면 이 안의 코드를 실행해
    print("저장에 실패했습니다. $e"); // 저장에 실패한 경우
  }
}
Future<void> main() async { // 동기 : void main() {
  //프로그램의 시작점
  List<StudentScore> students = await loadStudentDataAsync('student.txt'); // 동기 :   List<StudentScore> students = loadStudentDat('student.txt');
  //loadStudentData('student.txt') = student.txt 파일을 읽어서 
  // 학생들 정보를 StudentScore 객체로 만들어 리스트 상자에 담아서 돌려준다
  StudentScore? selected;
  // StudentScore? = 학생 한명을 가리키는 변수인데 아직 null 일 수 있다는 뜻
  // selected = 사용자가 고른 학생을 여기에 넣을거야. 지금은 null 상태

  while (true) { // break; 만나기 까지 계속해서 반복해
    print("어떤 학생의 통계를 확인 하시겠습니까?");
    String name = stdin.readLineSync()!;
    // stdin.readLineSync()! 사용자가 키보드로 입력한 한 줄 읽어옴
    // 위 값을 String name에 담음

    for (var s in students) {
      if (s.name == name) {
        // s.name = 지금 보고 있는 학생의 이름
        // name = 사용자가 입력한 이름
        // == 두 값이 같아야 한다는 뜻
        selected = s; // 찾은 학생 s를 위의 selected 변수에 저장
        break; // for 반복문 종료
      }
    }

    if (selected != null) { // 학생 찾았니? 라는 질문, 참이라면 break 실행
      break; // while 반복문 종료
    } else { // 만약 학생을 못 찾았다면
      print("잘못 된 학생 이름을 입력하셨습니다. 다시 입력 해주세요.");
    }

    // for (var s in students) {
    //   s.showInfo();
    // }

    // print('학생 성적 프로그램 시작!');
    // StudentScore s = StudentScore('홍길동', 90);
    // // StudentScore() = 학생이라는 객체 만들기
    // // 홍길동이라는 학생을 만들고 s 라는 변수에 넣어둔다.
    // s.showInfo(); // s의 정보를 출력해라.
  }
  print('선택한 학생의 정보 입니다:');
  selected!.showInfo();
  // selected 변수 안에는 사용자가 입력한 이름에 해당하는 학생객체가 들어있음
  // showInfo() = StudentScore에 정의한 메서드
  // selected의 타입이 StudentScore? 라서 ! 쓰는게 안전
  // ! = 여기까지 코드가 온 시점에서는 selected가 null이 아니라는 걸 확신한다는 뜻

  String resultText = '이름: ${selected!.name}, 점수: ${selected!.score}';
  // String resultText = resultText 라는 이름의 문자열 변수 만들기
  // selected = while 문에서 찾아낸 학생 객체
  // selected!.name = 그 학생의 이름
  // ! = 여기까지 코드가 온 시점에서는 selected가 null이 아니라는 걸 확신한다는 뜻
  // ${} = 문자열 안에 끼워넣기
  await saveResults('result.txt', resultText); // 동기 : saveResults('result.txt', resultText);
  // result.txt라는 파일에 resultText에 담긴 내용을 저장해줘
}
