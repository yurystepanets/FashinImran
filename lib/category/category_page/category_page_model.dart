import '/components/category_component/category_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'category_page_widget.dart' show CategoryPageWidget;
import 'package:flutter/material.dart';

class CategoryPageModel extends FlutterFlowModel<CategoryPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for CategoryComponent dynamic component.
  late FlutterFlowDynamicModels<CategoryComponentModel> categoryComponentModels;

  @override
  void initState(BuildContext context) {
    categoryComponentModels =
        FlutterFlowDynamicModels(() => CategoryComponentModel());
  }

  @override
  void dispose() {
    categoryComponentModels.dispose();
  }
}
