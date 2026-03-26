import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _glSbxToken = prefs.getString('ff_glSbxToken') ?? _glSbxToken;
    });
    _safeInit(() {
      _gUserEmail = prefs.getString('ff_gUserEmail') ?? _gUserEmail;
    });
    _safeInit(() {
      _gDeviceId = prefs.getString('ff_gDeviceId') ?? _gDeviceId;
    });
    _safeInit(() {
      _gIsAuthorized = prefs.getBool('ff_gIsAuthorized') ?? _gIsAuthorized;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_gUserProfile')) {
        try {
          final serializedData = prefs.getString('ff_gUserProfile') ?? '{}';
          _gUserProfile =
              SbxUserStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_gShopProfile')) {
        try {
          final serializedData = prefs.getString('ff_gShopProfile') ?? '{}';
          _gShopProfile =
              ShopStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _gIsFirstRun = prefs.getBool('ff_gIsFirstRun') ?? _gIsFirstRun;
    });
    _safeInit(() {
      _gDiscount = prefs.getInt('ff_gDiscount') ?? _gDiscount;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _glSbxToken = '';
  String get glSbxToken => _glSbxToken;
  set glSbxToken(String value) {
    _glSbxToken = value;
    prefs.setString('ff_glSbxToken', value);
  }

  String _gUserEmail = '';
  String get gUserEmail => _gUserEmail;
  set gUserEmail(String value) {
    _gUserEmail = value;
    prefs.setString('ff_gUserEmail', value);
  }

  String _gDeviceId = 'no device';
  String get gDeviceId => _gDeviceId;
  set gDeviceId(String value) {
    _gDeviceId = value;
    prefs.setString('ff_gDeviceId', value);
  }

  bool _gIsAuthorized = false;
  bool get gIsAuthorized => _gIsAuthorized;
  set gIsAuthorized(bool value) {
    _gIsAuthorized = value;
    prefs.setBool('ff_gIsAuthorized', value);
  }

  SbxUserStruct _gUserProfile = SbxUserStruct.fromSerializableMap(
      jsonDecode('{\"id\":\"-1\",\"name\":\"Not Authorized\"}'));
  SbxUserStruct get gUserProfile => _gUserProfile;
  set gUserProfile(SbxUserStruct value) {
    _gUserProfile = value;
    prefs.setString('ff_gUserProfile', value.serialize());
  }

  void updateGUserProfileStruct(Function(SbxUserStruct) updateFn) {
    updateFn(_gUserProfile);
    prefs.setString('ff_gUserProfile', _gUserProfile.serialize());
  }

  ShopStruct _gShopProfile = ShopStruct();
  ShopStruct get gShopProfile => _gShopProfile;
  set gShopProfile(ShopStruct value) {
    _gShopProfile = value;
    prefs.setString('ff_gShopProfile', value.serialize());
  }

  void updateGShopProfileStruct(Function(ShopStruct) updateFn) {
    updateFn(_gShopProfile);
    prefs.setString('ff_gShopProfile', _gShopProfile.serialize());
  }

  bool _gIsFirstRun = true;
  bool get gIsFirstRun => _gIsFirstRun;
  set gIsFirstRun(bool value) {
    _gIsFirstRun = value;
    prefs.setBool('ff_gIsFirstRun', value);
  }

  int _gDiscount = 0;
  int get gDiscount => _gDiscount;
  set gDiscount(int value) {
    _gDiscount = value;
    prefs.setInt('ff_gDiscount', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
