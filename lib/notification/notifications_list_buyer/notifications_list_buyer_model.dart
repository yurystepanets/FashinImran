import '/components/notification_component/notification_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'notifications_list_buyer_widget.dart' show NotificationsListBuyerWidget;
import 'package:flutter/material.dart';

class NotificationsListBuyerModel
    extends FlutterFlowModel<NotificationsListBuyerWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Action Block - ActionBlockAuthCheck] action in Button widget.
  bool? abNotifAuthCheck;
  // Models for NotificationComponent dynamic component.
  late FlutterFlowDynamicModels<NotificationComponentModel>
      notificationComponentModels;
  // Stores action output result for [Action Block - ActionBlockAuthCheck] action in FloatingActionButton widget.
  bool? abNotif2AuthCheck;

  @override
  void initState(BuildContext context) {
    notificationComponentModels =
        FlutterFlowDynamicModels(() => NotificationComponentModel());
  }

  @override
  void dispose() {
    notificationComponentModels.dispose();
  }
}
