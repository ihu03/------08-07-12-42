import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'pass_word_cord_widget.dart' show PassWordCordWidget;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PassWordCordModel extends FlutterFlowModel<PassWordCordWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;

  // Firebase 인증용 verificationId
  late String verificationId;

  // State field(s) for Timer widget.
  final timerInitialTimeMs = 180000;
  int timerMilliseconds = 180000;
  String timerValue = StopWatchTimer.getDisplayTime(
    180000,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
  FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
    timerController.dispose();
  }

  /// SMS 코드 검증
  Future<void> verifySmsCode(BuildContext context) async {
    final smsCode = pinCodeController?.text?.trim();
    if (smsCode == null || smsCode.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('6자리 인증 코드를 입력해주세요.')),
      );
      return;
    }

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      // 인증 시도
      await FirebaseAuth.instance.signInWithCredential(credential);

      // 성공 시 비밀번호 재설정 페이지로 이동
      context.pushNamed('PassworRE');
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('인증 실패: ${e.message}')),
      );
    }
  }
}
