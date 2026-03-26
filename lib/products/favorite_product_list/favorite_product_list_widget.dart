import '/backend/api_requests/api_calls.dart';
import '/components/article_favorite_component/article_favorite_component_widget.dart';
import '/components/empty_list_widget/empty_list_widget_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';
import 'favorite_product_list_model.dart';
export 'favorite_product_list_model.dart';

class FavoriteProductListWidget extends StatefulWidget {
  const FavoriteProductListWidget({super.key});

  static String routeName = 'FavoriteProductList';
  static String routePath = '/favoriteProductList';

  @override
  State<FavoriteProductListWidget> createState() =>
      _FavoriteProductListWidgetState();
}

class _FavoriteProductListWidgetState extends State<FavoriteProductListWidget> {
  late FavoriteProductListModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FavoriteProductListModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Title(
        title: 'FavoriteProductList',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              automaticallyImplyLeading: false,
              title: Text(
                'Избранные',
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      font: GoogleFonts.ptSans(
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).fragrance,
                      fontSize: 24.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleLarge.fontStyle,
                    ),
              ),
              actions: [
                Container(
                  width: 100.0,
                  height: 100.0,
                  decoration: BoxDecoration(),
                  child: InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      context.pushNamed(NotificationsListBuyerWidget.routeName);
                    },
                    child: Icon(
                      Icons.notifications_none,
                      color: FlutterFlowTheme.of(context).primary900,
                      size: 29.0,
                    ),
                  ),
                ),
              ],
              centerTitle: true,
              elevation: 1.0,
            ),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(5.0, 15.0, 5.0, 0.0),
                child: RefreshIndicator(
                  onRefresh: () async {
                    safeSetState(
                        () => _model.listViewPagingController?.refresh());
                    await _model.waitForOnePageForListView();
                  },
                  child: PagedListView<ApiPagingParams, dynamic>.separated(
                    pagingController: _model.setListViewController(
                      (nextPageMarker) => ApiCallGetFavoritesCall.call(
                        startUrl: FFAppConstants.gProjectUrl,
                        userId: FFAppState().gUserProfile.id,
                        page: nextPageMarker.nextPageNumber,
                      ),
                    ),
                    padding: EdgeInsets.zero,
                    primary: false,
                    shrinkWrap: true,
                    reverse: false,
                    scrollDirection: Axis.vertical,
                    separatorBuilder: (_, __) => SizedBox(height: 10.0),
                    builderDelegate: PagedChildBuilderDelegate<dynamic>(
                      // Customize what your widget looks like when it's loading the first page.
                      firstPageProgressIndicatorBuilder: (_) => Center(
                        child: SizedBox(
                          width: 50.0,
                          height: 50.0,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              FlutterFlowTheme.of(context).primary,
                            ),
                          ),
                        ),
                      ),
                      // Customize what your widget looks like when it's loading another page.
                      newPageProgressIndicatorBuilder: (_) => Center(
                        child: SizedBox(
                          width: 50.0,
                          height: 50.0,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              FlutterFlowTheme.of(context).primary,
                            ),
                          ),
                        ),
                      ),
                      noItemsFoundIndicatorBuilder: (_) =>
                          EmptyListWidgetWidget(),
                      itemBuilder: (context, _, favArticleItemIndex) {
                        final favArticleItemItem = _model
                            .listViewPagingController!
                            .itemList![favArticleItemIndex];
                        return Container(
                          width: double.infinity,
                          height: 130.0,
                          decoration: BoxDecoration(),
                          child: wrapWithModel(
                            model:
                                _model.articleFavoriteComponentModels.getModel(
                              favArticleItemItem.id.toString(),
                              favArticleItemIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: ArticleFavoriteComponentWidget(
                              key: Key(
                                'Key2p9_${favArticleItemItem.id.toString()}',
                              ),
                              articleItem: favArticleItemItem,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}
