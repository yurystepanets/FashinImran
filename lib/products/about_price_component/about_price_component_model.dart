import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'about_price_component_widget.dart' show AboutPriceComponentWidget;
import 'package:flutter/material.dart';

class AboutPriceComponentModel
    extends FlutterFlowModel<AboutPriceComponentWidget> {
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
