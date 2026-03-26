import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'profile_seller_payment_widget.dart' show ProfileSellerPaymentWidget;
import 'package:flutter/material.dart';

class ProfileSellerPaymentModel
    extends FlutterFlowModel<ProfileSellerPaymentWidget> {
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
