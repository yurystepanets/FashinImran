import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'enter_code_page_widget.dart' show EnterCodePageWidget;
import 'package:flutter/material.dart';

class EnterCodePageModel extends FlutterFlowModel<EnterCodePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for txtPinCode widget.
  TextEditingController? txtPinCode;
  FocusNode? txtPinCodeFocusNode;
  String? Function(BuildContext, String?)? txtPinCodeValidator;
  // Stores action output result for [Backend Call - API (ApiCallGetToken)] action in Button widget.
  ApiCallResponse? apiResultGetToken;

  @override
  void initState(BuildContext context) {
    txtPinCode = TextEditingController();
  }

  @override
  void dispose() {
    txtPinCodeFocusNode?.dispose();
    txtPinCode?.dispose();
  }
}
