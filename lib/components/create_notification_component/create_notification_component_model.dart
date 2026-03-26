import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'create_notification_component_widget.dart'
    show CreateNotificationComponentWidget;
import 'package:flutter/material.dart';

class CreateNotificationComponentModel
    extends FlutterFlowModel<CreateNotificationComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for txtCaption widget.
  FocusNode? txtCaptionFocusNode;
  TextEditingController? txtCaptionTextController;
  String? Function(BuildContext, String?)? txtCaptionTextControllerValidator;
  // State field(s) for txtPostText widget.
  FocusNode? txtPostTextFocusNode;
  TextEditingController? txtPostTextTextController;
  String? Function(BuildContext, String?)? txtPostTextTextControllerValidator;
  // Stores action output result for [Backend Call - API (ApiCallAddPost)] action in Button widget.
  ApiCallResponse? apiResultAddPost;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtCaptionFocusNode?.dispose();
    txtCaptionTextController?.dispose();

    txtPostTextFocusNode?.dispose();
    txtPostTextTextController?.dispose();
  }
}
