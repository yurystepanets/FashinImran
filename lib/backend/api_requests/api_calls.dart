import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Ad Articles Form Group Code

class AdArticlesFormGroup {
  static String getBaseUrl({
    String? startUrl,
    int? shopId,
  }) {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId;
    return '${startUrl}/ArticleAd/';
  }

  static Map<String, String> headers = {};
  static GetCategoriesCall getCategoriesCall = GetCategoriesCall();
  static GetTopArticlesByCategoryCall getTopArticlesByCategoryCall =
      GetTopArticlesByCategoryCall();
}

class GetCategoriesCall {
  Future<ApiCallResponse> call({
    String? startUrl,
    int? shopId,
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId;
    final baseUrl = AdArticlesFormGroup.getBaseUrl(
      startUrl: startUrl,
      shopId: shopId,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetCategories',
      apiUrl: '${baseUrl}GetCategories',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'shopId': shopId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetTopArticlesByCategoryCall {
  Future<ApiCallResponse> call({
    String? userId = '',
    String? category = '',
    String? startUrl,
    int? shopId,
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId;
    final baseUrl = AdArticlesFormGroup.getBaseUrl(
      startUrl: startUrl,
      shopId: shopId,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetTopArticlesByCategory',
      apiUrl: '${baseUrl}GetTopArticlesByCategory',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'shopId': shopId,
        'userId': userId,
        'category': category,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Ad Articles Form Group Code

class ApiCallAuthPingCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    String? accessToken = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallAuthPing',
      apiUrl: '${startUrl}/sms/AuthPing',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallSendSmsCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? shopId,
    String? deviceId = '',
    String? phoneOrEmail = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallSendSms',
      apiUrl: '${startUrl}/sms/SendCode',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'phoneOrEmail': phoneOrEmail,
        'deviceId': deviceId,
        'shopId': shopId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetArticlesCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? shopId,
    int? page = 0,
    int? userId = 0,
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetArticles',
      apiUrl: '${startUrl}/Article/GetArticles',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'page': page,
        'shopId': shopId,
        'userId': userId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetArticlesByCategoryCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? shopId,
    int? page = 0,
    int? userId = 0,
    String? category = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetArticlesByCategory',
      apiUrl: '${startUrl}/Article/GetArticlesByCategory',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'page': page,
        'shopId': shopId,
        'userId': userId,
        'category': category,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetArticlePhotosCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? articleId = 305,
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetArticlePhotos',
      apiUrl: '${startUrl}/Article/GetArticlePhotos',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'articleId': articleId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetTokenCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    String? deviceId = '1',
    int? shopId,
    String? phoneOrEmail = 'palmos@mail.ru',
    String? code = '55829',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetToken',
      apiUrl:
          '${startUrl}/sms/CheckCode?phoneOrEmail=${phoneOrEmail}&code=${code}&deviceId=${deviceId}&shopId=${shopId}',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      bodyType: BodyType.NONE,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetFavoritesCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? userId = 4,
    int? page = 0,
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetFavorites',
      apiUrl: '${startUrl}/Article/GetArticleFavorites',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'page': page,
        'userId': userId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetProfileCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    String? phoneOrEmail = 'palmos@mail.ru',
    String? shopId,
    String? accessToken = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId.toString();

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetProfile',
      apiUrl: '${startUrl}/Profile/GetProfile',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {
        'phoneOrEmail': phoneOrEmail,
        'shopId': shopId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetCategoriesCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    String? shopId,
    String? accessToken = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId.toString();

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetCategories',
      apiUrl: '${startUrl}/Article/GetCategories',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {
        'shopId': shopId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallAddArticleToFavCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    String? articleId = '310',
    String? userId = '4',
    String? accessToken = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallAddArticleToFav',
      apiUrl:
          '${startUrl}/Article/AddArticleToFav?articleId=${articleId}&userId=${userId}',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallDelArticleFromFavCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    String? articleId = '310',
    String? userId = '4',
    String? accessToken = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallDelArticleFromFav',
      apiUrl:
          '${startUrl}/Article/DelArticleFromFav?articleId=${articleId}&userId=${userId}',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetTownsCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetTowns',
      apiUrl: '${startUrl}/Profile/GetTowns',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? towns(dynamic response) => (getJsonField(
        response,
        r'''$''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class ApiCallGetShopDiscountCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    String? shopId = '1',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetShopDiscount',
      apiUrl: '${startUrl}/Profile/GetShopDiscount',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'shopId': shopId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? discount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$''',
      ));
}

class ApiCallSaveShopDiscountCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    String? shopId = '1',
    String? discount = '55',
    String? accessToken = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallSaveShopDiscount',
      apiUrl:
          '${startUrl}/Profile/SaveShopDiscount?shopId=${shopId}&discount=${discount}',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? discount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$''',
      ));
}

class ApiCallGetShopCustomersCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? shopId,
    String? accessToken = '',
    int? page = 0,
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;
    shopId ??= FFAppConstants.gShopId;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetShopCustomers',
      apiUrl: '${startUrl}/Profile/GetShopCustomers',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {
        'shopId': shopId,
        'page': page,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? towns(dynamic response) => (getJsonField(
        response,
        r'''$''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class ApiCallSaveProfileCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? userId = 4,
    String? town = 'ffff',
    String? telMobile = 'ffff',
    String? telWhatapp = 'fff',
    String? name = 'ffff4444',
    String? customerType = '',
    String? accessToken = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    final ffApiRequestBody = '''
{
  "name": "${escapeStringForJson(name)}",
  "id": ${userId},
  "telMobile": "${escapeStringForJson(telMobile)}",
  "telWhatsApp": "${escapeStringForJson(telWhatapp)}",
  "town": "${escapeStringForJson(town)}",
  "customerType": "${escapeStringForJson(customerType)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallSaveProfile',
      apiUrl: '${startUrl}/Profile/SaveProfile',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetPostsCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? shopId = 1,
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetPosts',
      apiUrl: '${startUrl}/Post/GetPosts',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'shopId': shopId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallAddPostCall {
  static Future<ApiCallResponse> call({
    String? startUrl,
    int? shopId = 1,
    String? postText = 'fdfd',
    String? postCaption = 'dfdf',
    String? accessToken = '',
  }) async {
    startUrl ??= FFAppConstants.gProjectUrl;

    final ffApiRequestBody = '''
{
  "id": 0,
  "postText": "${escapeStringForJson(postText)}",
  "postCaption": "${escapeStringForJson(postCaption)}",
  "shopId": ${shopId},
  "createdDt": "2025-03-15T21:08:09.657Z",
  "postTypeId": 2,
  "postTypeName": "string",
  "createdDtString": "string"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallAddPost',
      apiUrl: '${startUrl}/Post/AddPost',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCallGetShopProfileCall {
  static Future<ApiCallResponse> call({
    int? shopId,
    String? startUrl,
    String? accessToken = '',
  }) async {
    shopId ??= FFAppConstants.gShopId;
    startUrl ??= FFAppConstants.gProjectUrl;

    return ApiManager.instance.makeApiCall(
      callName: 'ApiCallGetShopProfile',
      apiUrl: '${startUrl}/Profile/GetShopProfile',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {
        'shopId': shopId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
