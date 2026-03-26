// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CheckCodeResponseStruct extends BaseStruct {
  CheckCodeResponseStruct({
    String? accessToken,
    String? username,
  })  : _accessToken = accessToken,
        _username = username;

  // "access_token" field.
  String? _accessToken;
  String get accessToken => _accessToken ?? '';
  set accessToken(String? val) => _accessToken = val;

  bool hasAccessToken() => _accessToken != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  set username(String? val) => _username = val;

  bool hasUsername() => _username != null;

  static CheckCodeResponseStruct fromMap(Map<String, dynamic> data) =>
      CheckCodeResponseStruct(
        accessToken: data['access_token'] as String?,
        username: data['username'] as String?,
      );

  static CheckCodeResponseStruct? maybeFromMap(dynamic data) => data is Map
      ? CheckCodeResponseStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'access_token': _accessToken,
        'username': _username,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'access_token': serializeParam(
          _accessToken,
          ParamType.String,
        ),
        'username': serializeParam(
          _username,
          ParamType.String,
        ),
      }.withoutNulls;

  static CheckCodeResponseStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      CheckCodeResponseStruct(
        accessToken: deserializeParam(
          data['access_token'],
          ParamType.String,
          false,
        ),
        username: deserializeParam(
          data['username'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CheckCodeResponseStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CheckCodeResponseStruct &&
        accessToken == other.accessToken &&
        username == other.username;
  }

  @override
  int get hashCode => const ListEquality().hash([accessToken, username]);
}

CheckCodeResponseStruct createCheckCodeResponseStruct({
  String? accessToken,
  String? username,
}) =>
    CheckCodeResponseStruct(
      accessToken: accessToken,
      username: username,
    );
