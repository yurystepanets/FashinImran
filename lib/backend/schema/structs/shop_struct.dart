// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ShopStruct extends BaseStruct {
  ShopStruct({
    int? id,
    String? name,
    String? description,
    String? vkGroupName,
    String? createDt,
    String? shareLinkText,
    String? whatsAppNum,
    String? whatsAppSellerPrompt,
    String? whatsAppCustomerPrompt,
    bool? isOffline,
  })  : _id = id,
        _name = name,
        _description = description,
        _vkGroupName = vkGroupName,
        _createDt = createDt,
        _shareLinkText = shareLinkText,
        _whatsAppNum = whatsAppNum,
        _whatsAppSellerPrompt = whatsAppSellerPrompt,
        _whatsAppCustomerPrompt = whatsAppCustomerPrompt,
        _isOffline = isOffline;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "vkGroupName" field.
  String? _vkGroupName;
  String get vkGroupName => _vkGroupName ?? '';
  set vkGroupName(String? val) => _vkGroupName = val;

  bool hasVkGroupName() => _vkGroupName != null;

  // "createDt" field.
  String? _createDt;
  String get createDt => _createDt ?? '';
  set createDt(String? val) => _createDt = val;

  bool hasCreateDt() => _createDt != null;

  // "shareLinkText" field.
  String? _shareLinkText;
  String get shareLinkText => _shareLinkText ?? '';
  set shareLinkText(String? val) => _shareLinkText = val;

  bool hasShareLinkText() => _shareLinkText != null;

  // "whatsAppNum" field.
  String? _whatsAppNum;
  String get whatsAppNum => _whatsAppNum ?? '';
  set whatsAppNum(String? val) => _whatsAppNum = val;

  bool hasWhatsAppNum() => _whatsAppNum != null;

  // "whatsAppSellerPrompt" field.
  String? _whatsAppSellerPrompt;
  String get whatsAppSellerPrompt => _whatsAppSellerPrompt ?? '';
  set whatsAppSellerPrompt(String? val) => _whatsAppSellerPrompt = val;

  bool hasWhatsAppSellerPrompt() => _whatsAppSellerPrompt != null;

  // "whatsAppCustomerPrompt" field.
  String? _whatsAppCustomerPrompt;
  String get whatsAppCustomerPrompt => _whatsAppCustomerPrompt ?? '';
  set whatsAppCustomerPrompt(String? val) => _whatsAppCustomerPrompt = val;

  bool hasWhatsAppCustomerPrompt() => _whatsAppCustomerPrompt != null;

  // "isOffline" field.
  bool? _isOffline;
  bool get isOffline => _isOffline ?? false;
  set isOffline(bool? val) => _isOffline = val;

  bool hasIsOffline() => _isOffline != null;

  static ShopStruct fromMap(Map<String, dynamic> data) => ShopStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        description: data['description'] as String?,
        vkGroupName: data['vkGroupName'] as String?,
        createDt: data['createDt'] as String?,
        shareLinkText: data['shareLinkText'] as String?,
        whatsAppNum: data['whatsAppNum'] as String?,
        whatsAppSellerPrompt: data['whatsAppSellerPrompt'] as String?,
        whatsAppCustomerPrompt: data['whatsAppCustomerPrompt'] as String?,
        isOffline: data['isOffline'] as bool?,
      );

  static ShopStruct? maybeFromMap(dynamic data) =>
      data is Map ? ShopStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'description': _description,
        'vkGroupName': _vkGroupName,
        'createDt': _createDt,
        'shareLinkText': _shareLinkText,
        'whatsAppNum': _whatsAppNum,
        'whatsAppSellerPrompt': _whatsAppSellerPrompt,
        'whatsAppCustomerPrompt': _whatsAppCustomerPrompt,
        'isOffline': _isOffline,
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
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'vkGroupName': serializeParam(
          _vkGroupName,
          ParamType.String,
        ),
        'createDt': serializeParam(
          _createDt,
          ParamType.String,
        ),
        'shareLinkText': serializeParam(
          _shareLinkText,
          ParamType.String,
        ),
        'whatsAppNum': serializeParam(
          _whatsAppNum,
          ParamType.String,
        ),
        'whatsAppSellerPrompt': serializeParam(
          _whatsAppSellerPrompt,
          ParamType.String,
        ),
        'whatsAppCustomerPrompt': serializeParam(
          _whatsAppCustomerPrompt,
          ParamType.String,
        ),
        'isOffline': serializeParam(
          _isOffline,
          ParamType.bool,
        ),
      }.withoutNulls;

  static ShopStruct fromSerializableMap(Map<String, dynamic> data) =>
      ShopStruct(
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
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        vkGroupName: deserializeParam(
          data['vkGroupName'],
          ParamType.String,
          false,
        ),
        createDt: deserializeParam(
          data['createDt'],
          ParamType.String,
          false,
        ),
        shareLinkText: deserializeParam(
          data['shareLinkText'],
          ParamType.String,
          false,
        ),
        whatsAppNum: deserializeParam(
          data['whatsAppNum'],
          ParamType.String,
          false,
        ),
        whatsAppSellerPrompt: deserializeParam(
          data['whatsAppSellerPrompt'],
          ParamType.String,
          false,
        ),
        whatsAppCustomerPrompt: deserializeParam(
          data['whatsAppCustomerPrompt'],
          ParamType.String,
          false,
        ),
        isOffline: deserializeParam(
          data['isOffline'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'ShopStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ShopStruct &&
        id == other.id &&
        name == other.name &&
        description == other.description &&
        vkGroupName == other.vkGroupName &&
        createDt == other.createDt &&
        shareLinkText == other.shareLinkText &&
        whatsAppNum == other.whatsAppNum &&
        whatsAppSellerPrompt == other.whatsAppSellerPrompt &&
        whatsAppCustomerPrompt == other.whatsAppCustomerPrompt &&
        isOffline == other.isOffline;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        name,
        description,
        vkGroupName,
        createDt,
        shareLinkText,
        whatsAppNum,
        whatsAppSellerPrompt,
        whatsAppCustomerPrompt,
        isOffline
      ]);
}

ShopStruct createShopStruct({
  int? id,
  String? name,
  String? description,
  String? vkGroupName,
  String? createDt,
  String? shareLinkText,
  String? whatsAppNum,
  String? whatsAppSellerPrompt,
  String? whatsAppCustomerPrompt,
  bool? isOffline,
}) =>
    ShopStruct(
      id: id,
      name: name,
      description: description,
      vkGroupName: vkGroupName,
      createDt: createDt,
      shareLinkText: shareLinkText,
      whatsAppNum: whatsAppNum,
      whatsAppSellerPrompt: whatsAppSellerPrompt,
      whatsAppCustomerPrompt: whatsAppCustomerPrompt,
      isOffline: isOffline,
    );
