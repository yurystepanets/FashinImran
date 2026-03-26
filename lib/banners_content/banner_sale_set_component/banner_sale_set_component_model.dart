import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'banner_sale_set_component_widget.dart'
    show BannerSaleSetComponentWidget;
import 'package:flutter/material.dart';

class BannerSaleSetComponentModel
    extends FlutterFlowModel<BannerSaleSetComponentWidget> {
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
