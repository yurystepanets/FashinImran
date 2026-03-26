import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'user_agreement_widget.dart' show UserAgreementWidget;
import 'package:flutter/material.dart';

class UserAgreementModel extends FlutterFlowModel<UserAgreementWidget> {
  ///  State fields for stateful widgets in this page.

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
