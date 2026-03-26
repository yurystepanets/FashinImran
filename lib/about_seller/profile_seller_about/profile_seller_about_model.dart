import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'profile_seller_about_widget.dart' show ProfileSellerAboutWidget;
import 'package:flutter/material.dart';

class ProfileSellerAboutModel
    extends FlutterFlowModel<ProfileSellerAboutWidget> {
  ///  State fields for stateful widgets in this component.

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
