import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/article_favorite_component/article_favorite_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'favorite_product_list_widget.dart' show FavoriteProductListWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class FavoriteProductListModel
    extends FlutterFlowModel<FavoriteProductListWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for ListView widget.

  PagingController<ApiPagingParams, dynamic>? listViewPagingController;
  Function(ApiPagingParams nextPageMarker)? listViewApiCall;

  // Models for ArticleFavoriteComponent dynamic component.
  late FlutterFlowDynamicModels<ArticleFavoriteComponentModel>
      articleFavoriteComponentModels;

  @override
  void initState(BuildContext context) {
    articleFavoriteComponentModels =
        FlutterFlowDynamicModels(() => ArticleFavoriteComponentModel());
  }

  @override
  void dispose() {
    listViewPagingController?.dispose();
    articleFavoriteComponentModels.dispose();
  }

  /// Action blocks.
  Future actionBlockFavListRefresh(BuildContext context) async {
    var confirmDialogResponse = await showDialog<bool>(
          context: context,
          builder: (alertDialogContext) {
            return AlertDialog(
              content: Text('xxxxx'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext, false),
                  child: Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext, true),
                  child: Text('Confirm'),
                ),
              ],
            );
          },
        ) ??
        false;
  }

  /// Additional helper methods.
  PagingController<ApiPagingParams, dynamic> setListViewController(
    Function(ApiPagingParams) apiCall,
  ) {
    listViewApiCall = apiCall;
    return listViewPagingController ??= _createListViewController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createListViewController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller..addPageRequestListener(listViewApiCallGetFavoritesPage);
  }

  void listViewApiCallGetFavoritesPage(ApiPagingParams nextPageMarker) =>
      listViewApiCall!(nextPageMarker)
          .then((listViewApiCallGetFavoritesResponse) {
        final pageItems = ((listViewApiCallGetFavoritesResponse.jsonBody
                        .toList()
                        .map<ArticleStruct?>(ArticleStruct.maybeFromMap)
                        .toList() as Iterable<ArticleStruct?>)
                    .withoutNulls ??
                [])
            .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        listViewPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: listViewApiCallGetFavoritesResponse,
                )
              : null,
        );
      });

  Future waitForOnePageForListView({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (listViewPagingController?.nextPageKey?.nextPageNumber ?? 0) > 0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
