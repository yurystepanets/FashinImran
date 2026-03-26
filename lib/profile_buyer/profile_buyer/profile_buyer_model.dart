import '/backend/api_requests/api_calls.dart';
import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_buyer_widget.dart' show ProfileBuyerWidget;
import 'package:flutter/material.dart';

class ProfileBuyerModel extends FlutterFlowModel<ProfileBuyerWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (ApiCallAuthPing)] action in Container widget.
  ApiCallResponse? apiResultPing;
  // Stores action output result for [Action Block - ActionBlockAuthPing] action in Column widget.
  bool? apiPingResultForUsers;
  // Model for ShowBoxComponent component.
  late ShowBoxComponentModel showBoxComponentModel;

  @override
  void initState(BuildContext context) {
    showBoxComponentModel = createModel(context, () => ShowBoxComponentModel());
  }

  @override
  void dispose() {
    showBoxComponentModel.dispose();
  }
}
