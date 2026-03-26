// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SbxUserStruct extends BaseStruct {
  SbxUserStruct({
    int? id,
    String? name,
    String? phoneOrEmail,
    String? telMobile,
    String? town,
    int? shopId,
    String? customerType,
    int? userTypeId,
    DateTime? lastRunDt,
  })  : _id = id,
        _name = name,
        _phoneOrEmail = phoneOrEmail,
        _telMobile = telMobile,
        _town = town,
        _shopId = shopId,
        _customerType = customerType,
        _userTypeId = userTypeId,
        _lastRunDt = lastRunDt;

  // "id" field.
  int? _id;
  int get id => _id ?? -1;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? 'Not Authorized';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "phoneOrEmail" field.
  String? _phoneOrEmail;
  String get phoneOrEmail => _phoneOrEmail ?? 'Not Authorized';
  set phoneOrEmail(String? val) => _phoneOrEmail = val;

  bool hasPhoneOrEmail() => _phoneOrEmail != null;

  // "telMobile" field.
  String? _telMobile;
  String get telMobile => _telMobile ?? 'Not Authorized';
  set telMobile(String? val) => _telMobile = val;

  bool hasTelMobile() => _telMobile != null;

  // "town" field.
  String? _town;
  String get town => _town ?? '';
  set town(String? val) => _town = val;

  bool hasTown() => _town != null;

  // "shopId" field.
  int? _shopId;
  int get shopId => _shopId ?? 0;
  set shopId(int? val) => _shopId = val;

  void incrementShopId(int amount) => shopId = shopId + amount;

  bool hasShopId() => _shopId != null;

  // "customerType" field.
  String? _customerType;
  String get customerType => _customerType ?? '';
  set customerType(String? val) => _customerType = val;

  bool hasCustomerType() => _customerType != null;

  // "userTypeId" field.
  int? _userTypeId;
  int get userTypeId => _userTypeId ?? 0;
  set userTypeId(int? val) => _userTypeId = val;

  void incrementUserTypeId(int amount) => userTypeId = userTypeId + amount;

  bool hasUserTypeId() => _userTypeId != null;

  // "lastRunDt" field.
  DateTime? _lastRunDt;
  DateTime? get lastRunDt => _lastRunDt;
  set lastRunDt(DateTime? val) => _lastRunDt = val;

  bool hasLastRunDt() => _lastRunDt != null;

  static SbxUserStruct fromMap(Map<String, dynamic> data) => SbxUserStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        phoneOrEmail: data['phoneOrEmail'] as String?,
        telMobile: data['telMobile'] as String?,
        town: data['town'] as String?,
        shopId: castToType<int>(data['shopId']),
        customerType: data['customerType'] as String?,
        userTypeId: castToType<int>(data['userTypeId']),
        lastRunDt: data['lastRunDt'] as DateTime?,
      );

  static SbxUserStruct? maybeFromMap(dynamic data) =>
      data is Map ? SbxUserStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'phoneOrEmail': _phoneOrEmail,
        'telMobile': _telMobile,
        'town': _town,
        'shopId': _shopId,
        'customerType': _customerType,
        'userTypeId': _userTypeId,
        'lastRunDt': _lastRunDt,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'phoneOrEmail': serializeParam(
          _phoneOrEmail,
          ParamType.String,
        ),
        'telMobile': serializeParam(
          _telMobile,
          ParamType.String,
        ),
        'town': serializeParam(
          _town,
          ParamType.String,
        ),
        'shopId': serializeParam(
          _shopId,
          ParamType.int,
        ),
        'customerType': serializeParam(
          _customerType,
          ParamType.String,
        ),
        'userTypeId': serializeParam(
          _userTypeId,
          ParamType.int,
        ),
        'lastRunDt': serializeParam(
          _lastRunDt,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static SbxUserStruct fromSerializableMap(Map<String, dynamic> data) =>
      SbxUserStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        phoneOrEmail: deserializeParam(
          data['phoneOrEmail'],
          ParamType.String,
          false,
        ),
        telMobile: deserializeParam(
          data['telMobile'],
          ParamType.String,
          false,
        ),
        town: deserializeParam(
          data['town'],
          ParamType.String,
          false,
        ),
        shopId: deserializeParam(
          data['shopId'],
          ParamType.int,
          false,
        ),
        customerType: deserializeParam(
          data['customerType'],
          ParamType.String,
          false,
        ),
        userTypeId: deserializeParam(
          data['userTypeId'],
          ParamType.int,
          false,
        ),
        lastRunDt: deserializeParam(
          data['lastRunDt'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'SbxUserStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SbxUserStruct &&
        id == other.id &&
        name == other.name &&
        phoneOrEmail == other.phoneOrEmail &&
        telMobile == other.telMobile &&
        town == other.town &&
        shopId == other.shopId &&
        customerType == other.customerType &&
        userTypeId == other.userTypeId &&
        lastRunDt == other.lastRunDt;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        name,
        phoneOrEmail,
        telMobile,
        town,
        shopId,
        customerType,
        userTypeId,
        lastRunDt
      ]);
}

SbxUserStruct createSbxUserStruct({
  int? id,
  String? name,
  String? phoneOrEmail,
  String? telMobile,
  String? town,
  int? shopId,
  String? customerType,
  int? userTypeId,
  DateTime? lastRunDt,
}) =>
    SbxUserStruct(
      id: id,
      name: name,
      phoneOrEmail: phoneOrEmail,
      telMobile: telMobile,
      town: town,
      shopId: shopId,
      customerType: customerType,
      userTypeId: userTypeId,
      lastRunDt: lastRunDt,
    );
