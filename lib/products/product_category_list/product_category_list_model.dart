import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/article_component/article_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'product_category_list_widget.dart' show ProductCategoryListWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ProductCategoryListModel
    extends FlutterFlowModel<ProductCategoryListWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for GridView widget.

  PagingController<ApiPagingParams, dynamic>? gridViewPagingController;
  Function(ApiPagingParams nextPageMarker)? gridViewApiCall;

  // Models for ArticleComponent dynamic component.
  late FlutterFlowDynamicModels<ArticleComponentModel> articleComponentModels;

  @override
  void initState(BuildContext context) {
    articleComponentModels =
        FlutterFlowDynamicModels(() => ArticleComponentModel());
  }

  @override
  void dispose() {
    gridViewPagingController?.dispose();
    articleComponentModels.dispose();
  }

  /// Additional helper methods.
  PagingController<ApiPagingParams, dynamic> setGridViewController(
    Function(ApiPagingParams) apiCall,
  ) {
    gridViewApiCall = apiCall;
    return gridViewPagingController ??= _createGridViewController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createGridViewController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller
      ..addPageRequestListener(gridViewApiCallGetArticlesByCategoryPage);
  }

  void gridViewApiCallGetArticlesByCategoryPage(
          ApiPagingParams nextPageMarker) =>
      gridViewApiCall!(nextPageMarker)
          .then((gridViewApiCallGetArticlesByCategoryResponse) {
        final pageItems = ((gridViewApiCallGetArticlesByCategoryResponse
                        .jsonBody
                        .toList()
                        .map<ArticleStruct?>(ArticleStruct.maybeFromMap)
                        .toList() as Iterable<ArticleStruct?>)
                    .withoutNulls ??
                [])
            .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        gridViewPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: gridViewApiCallGetArticlesByCategoryResponse,
                )
              : null,
        );
      });

  Future waitForOnePageForGridView({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (gridViewPagingController?.nextPageKey?.nextPageNumber ?? 0) > 0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
