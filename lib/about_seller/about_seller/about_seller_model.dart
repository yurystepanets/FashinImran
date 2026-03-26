import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'about_seller_widget.dart' show AboutSellerWidget;
import 'package:flutter/material.dart';

class AboutSellerModel extends FlutterFlowModel<AboutSellerWidget> {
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
