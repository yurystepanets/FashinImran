import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'profile_buyer_page_widget.dart' show ProfileBuyerPageWidget;
import 'package:flutter/material.dart';

class ProfileBuyerPageModel extends FlutterFlowModel<ProfileBuyerPageWidget> {
  ///  Local state fields for this page.

  SbxUserStruct? pageProfile;
  void updatePageProfileStruct(Function(SbxUserStruct) updateFn) {
    updateFn(pageProfile ??= SbxUserStruct());
  }

  ///  State fields for stateful widgets in this page.

  // State field(s) for txtNameField widget.
  FocusNode? txtNameFieldFocusNode;
  TextEditingController? txtNameFieldTextController;
  String? Function(BuildContext, String?)? txtNameFieldTextControllerValidator;
  // State field(s) for txtEmailField widget.
  FocusNode? txtEmailFieldFocusNode;
  TextEditingController? txtEmailFieldTextController;
  String? Function(BuildContext, String?)? txtEmailFieldTextControllerValidator;
  // State field(s) for txtPhoneField widget.
  FocusNode? txtPhoneFieldFocusNode;
  TextEditingController? txtPhoneFieldTextController;
  String? Function(BuildContext, String?)? txtPhoneFieldTextControllerValidator;
  // State field(s) for cbxTown widget.
  String? cbxTownValue;
  FormFieldController<String>? cbxTownValueController;
  // State field(s) for cbxUserType widget.
  String? cbxUserTypeValue;
  FormFieldController<String>? cbxUserTypeValueController;
  // Stores action output result for [Backend Call - API (ApiCallSaveProfile)] action in Button widget.
  ApiCallResponse? apiResult1xa;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNameFieldFocusNode?.dispose();
    txtNameFieldTextController?.dispose();

    txtEmailFieldFocusNode?.dispose();
    txtEmailFieldTextController?.dispose();

    txtPhoneFieldFocusNode?.dispose();
    txtPhoneFieldTextController?.dispose();
  }
}
