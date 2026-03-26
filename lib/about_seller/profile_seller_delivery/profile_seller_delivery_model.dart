import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'profile_seller_delivery_widget.dart' show ProfileSellerDeliveryWidget;
import 'package:flutter/material.dart';

class ProfileSellerDeliveryModel
    extends FlutterFlowModel<ProfileSellerDeliveryWidget> {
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
