import '/alert_component/need_registration/need_registration_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/create_discount_component/create_discount_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/actions/actions.dart' as action_blocks;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

Future actionBlockLoadProfile(BuildContext context) async {
  ApiCallResponse? apiResultProfileLoaded;

  apiResultProfileLoaded = await ApiCallGetProfileCall.call(
    accessToken: FFAppState().glSbxToken,
    startUrl: FFAppConstants.gProjectUrl,
    phoneOrEmail: FFAppState().gUserEmail,
    shopId: FFAppConstants.gShopId.toString(),
  );

  if ((apiResultProfileLoaded.succeeded ?? true)) {
    FFAppState().gUserProfile =
        SbxUserStruct.maybeFromMap((apiResultProfileLoaded.jsonBody ?? ''))!;
  }
}

/// write to whatsapp
Future actionBlockWhatsAppToSeller(BuildContext context) async {
  if (FFAppState().gIsAuthorized == true) {
    unawaited(
      () async {
        await launchURL(
            'whatsapp://send?phone=${FFAppState().gShopProfile.whatsAppNum}&text=${FFAppState().gShopProfile.whatsAppCustomerPrompt}');
      }(),
    );
  } else {
    await action_blocks.actionBlockAuthCheck(
      context,
      promtText: 'Чтобы написать нам в WhatsApp  войдите в приложение.',
    );
  }
}

Future actionBlockAddToFavorite(
  BuildContext context, {
  required String? startUrl,
  required int? userId,
  required int? articleId,
  required bool? isFavorite,
  required String? promptText,
}) async {
  bool? actionBlockAuthCheckResult;
  ApiCallResponse? apiResultAddedToFav;
  ApiCallResponse? apiResultDelFromFav;

  // Registration
  actionBlockAuthCheckResult = await action_blocks.actionBlockAuthCheck(
    context,
    promtText: promptText,
  );
  if (actionBlockAuthCheckResult == true) {
    if (isFavorite == true) {
      apiResultAddedToFav = await ApiCallAddArticleToFavCall.call(
        startUrl: FFAppConstants.gProjectUrl,
        articleId: articleId?.toString(),
        userId: userId?.toString(),
        accessToken: FFAppState().glSbxToken,
      );

      if ((apiResultAddedToFav.succeeded ?? true) == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Товар добавлен в избранные!',
              style: TextStyle(
                color: FlutterFlowTheme.of(context).primaryText,
              ),
            ),
            duration: Duration(milliseconds: 1000),
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          ),
        );
      }
    } else {
      apiResultDelFromFav = await ApiCallDelArticleFromFavCall.call(
        startUrl: startUrl,
        articleId: articleId?.toString(),
        userId: userId?.toString(),
        accessToken: FFAppState().glSbxToken,
      );

      if ((apiResultDelFromFav.succeeded ?? true) == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Товар удален из избранных!',
              style: TextStyle(
                color: FlutterFlowTheme.of(context).primaryText,
              ),
            ),
            duration: Duration(milliseconds: 1000),
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          ),
        );
      }
    }
  }
}

Future actionBlockNavigateToSeller(BuildContext context) async {
  context.pushNamed(AboutSellerWidget.routeName);
}

Future actionBlockShare(BuildContext context) async {
  await Share.share(
    FFAppState().gShopProfile.shareLinkText,
    sharePositionOrigin: getWidgetBoundingBox(context),
  );
}

Future<bool> actionBlockAuthCheck(
  BuildContext context, {
  String? promtText,
}) async {
  ApiCallResponse? apiResultPing;
  String? actionResultNeedRegistration;

  // PING TOKEN
  apiResultPing = await ApiCallAuthPingCall.call(
    startUrl: FFAppConstants.gProjectUrl,
    accessToken: FFAppState().glSbxToken,
  );

  if ((apiResultPing.succeeded ?? true)) {
    // Set IsAuthorized
    FFAppState().gIsAuthorized = true;
    return true;
  } else {
    FFAppState().gIsAuthorized = false;
    await showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      enableDrag: false,
      context: context,
      builder: (context) {
        return Padding(
          padding: MediaQuery.viewInsetsOf(context),
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.7,
            child: NeedRegistrationWidget(
              promtText: promtText,
            ),
          ),
        );
      },
    ).then((value) => actionResultNeedRegistration = value);

    if (actionResultNeedRegistration == 'yes') {
      context.pushNamed(CreateAccountPageWidget.routeName);

      return false;
    } else {
      return false;
    }
  }
}

Future actionBlockLoadShopProfile(BuildContext context) async {
  ApiCallResponse? apiResultShopProfile;

  apiResultShopProfile = await ApiCallGetShopProfileCall.call(
    accessToken: FFAppState().glSbxToken,
    startUrl: FFAppConstants.gProjectUrl,
    shopId: FFAppConstants.gShopId,
  );

  if ((apiResultShopProfile.succeeded ?? true)) {
    FFAppState().gShopProfile =
        ShopStruct.maybeFromMap((apiResultShopProfile.jsonBody ?? ''))!;
  }
}

Future actionBlockLogOut(BuildContext context) async {
  // Token+isAuthorized+isFirstRun
  FFAppState().glSbxToken = '';
  FFAppState().gIsAuthorized = false;
  FFAppState().gIsFirstRun = true;
  // Reset Profile
  FFAppState().updateGUserProfileStruct(
    (e) => e
      ..id = -1
      ..name = null
      ..phoneOrEmail = null
      ..telMobile = null
      ..town = null
      ..customerType = null
      ..userTypeId = null,
  );
}

/// To check and update app state  without any  logic and iteractions
Future<bool> actionBlockAuthPing(BuildContext context) async {
  ApiCallResponse? apiPingResut;

  apiPingResut = await ApiCallAuthPingCall.call(
    startUrl: FFAppConstants.gProjectUrl,
    accessToken: FFAppState().glSbxToken,
  );

  if ((apiPingResut.succeeded ?? true)) {
    // Update gIsAuthorized to True
    FFAppState().gIsAuthorized = true;
    return true;
  } else {
    // Update gIsAuthorized to FALSE
    FFAppState().gIsAuthorized = false;
    // Clear Token
    FFAppState().glSbxToken = '';
    return false;
  }
}

Future actionBlockGetDiscount(BuildContext context) async {
  ApiCallResponse? apiResultDiscount;

  apiResultDiscount = await ApiCallGetShopDiscountCall.call(
    startUrl: FFAppConstants.gProjectUrl,
    shopId: FFAppConstants.gShopId.toString(),
  );

  if ((apiResultDiscount.succeeded ?? true)) {
    FFAppState().gDiscount = getJsonField(
      (apiResultDiscount.jsonBody ?? ''),
      r'''$''',
    );
  }
}

Future actionBlockSetDiscount(BuildContext context) async {
  bool? abDiscountAuthCheck;

  abDiscountAuthCheck = await action_blocks.actionBlockAuthCheck(context);
  if (abDiscountAuthCheck == true) {
    await showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        return Padding(
          padding: MediaQuery.viewInsetsOf(context),
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.4,
            child: CreateDiscountComponentWidget(),
          ),
        );
      },
    );
  }
}
