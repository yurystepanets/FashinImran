// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostStruct extends BaseStruct {
  PostStruct({
    int? id,
    String? postText,
    String? postCaption,
    int? postTypeId,
    String? createdDt,
    int? shopId,
    String? postTypeName,
    String? createdDtString,
  })  : _id = id,
        _postText = postText,
        _postCaption = postCaption,
        _postTypeId = postTypeId,
        _createdDt = createdDt,
        _shopId = shopId,
        _postTypeName = postTypeName,
        _createdDtString = createdDtString;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "postText" field.
  String? _postText;
  String get postText => _postText ?? '';
  set postText(String? val) => _postText = val;

  bool hasPostText() => _postText != null;

  // "postCaption" field.
  String? _postCaption;
  String get postCaption => _postCaption ?? '';
  set postCaption(String? val) => _postCaption = val;

  bool hasPostCaption() => _postCaption != null;

  // "postTypeId" field.
  int? _postTypeId;
  int get postTypeId => _postTypeId ?? 0;
  set postTypeId(int? val) => _postTypeId = val;

  void incrementPostTypeId(int amount) => postTypeId = postTypeId + amount;

  bool hasPostTypeId() => _postTypeId != null;

  // "createdDt" field.
  String? _createdDt;
  String get createdDt => _createdDt ?? '';
  set createdDt(String? val) => _createdDt = val;

  bool hasCreatedDt() => _createdDt != null;

  // "shopId" field.
  int? _shopId;
  int get shopId => _shopId ?? 0;
  set shopId(int? val) => _shopId = val;

  void incrementShopId(int amount) => shopId = shopId + amount;

  bool hasShopId() => _shopId != null;

  // "postTypeName" field.
  String? _postTypeName;
  String get postTypeName => _postTypeName ?? '';
  set postTypeName(String? val) => _postTypeName = val;

  bool hasPostTypeName() => _postTypeName != null;

  // "createdDtString" field.
  String? _createdDtString;
  String get createdDtString => _createdDtString ?? '';
  set createdDtString(String? val) => _createdDtString = val;

  bool hasCreatedDtString() => _createdDtString != null;

  static PostStruct fromMap(Map<String, dynamic> data) => PostStruct(
        id: castToType<int>(data['id']),
        postText: data['postText'] as String?,
        postCaption: data['postCaption'] as String?,
        postTypeId: castToType<int>(data['postTypeId']),
        createdDt: data['createdDt'] as String?,
        shopId: castToType<int>(data['shopId']),
        postTypeName: data['postTypeName'] as String?,
        createdDtString: data['createdDtString'] as String?,
      );

  static PostStruct? maybeFromMap(dynamic data) =>
      data is Map ? PostStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'postText': _postText,
        'postCaption': _postCaption,
        'postTypeId': _postTypeId,
        'createdDt': _createdDt,
        'shopId': _shopId,
        'postTypeName': _postTypeName,
        'createdDtString': _createdDtString,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'postText': serializeParam(
          _postText,
          ParamType.String,
        ),
        'postCaption': serializeParam(
          _postCaption,
          ParamType.String,
        ),
        'postTypeId': serializeParam(
          _postTypeId,
          ParamType.int,
        ),
        'createdDt': serializeParam(
          _createdDt,
          ParamType.String,
        ),
        'shopId': serializeParam(
          _shopId,
          ParamType.int,
        ),
        'postTypeName': serializeParam(
          _postTypeName,
          ParamType.String,
        ),
        'createdDtString': serializeParam(
          _createdDtString,
          ParamType.String,
        ),
      }.withoutNulls;

  static PostStruct fromSerializableMap(Map<String, dynamic> data) =>
      PostStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        postText: deserializeParam(
          data['postText'],
          ParamType.String,
          false,
        ),
        postCaption: deserializeParam(
          data['postCaption'],
          ParamType.String,
          false,
        ),
        postTypeId: deserializeParam(
          data['postTypeId'],
          ParamType.int,
          false,
        ),
        createdDt: deserializeParam(
          data['createdDt'],
          ParamType.String,
          false,
        ),
        shopId: deserializeParam(
          data['shopId'],
          ParamType.int,
          false,
        ),
        postTypeName: deserializeParam(
          data['postTypeName'],
          ParamType.String,
          false,
        ),
        createdDtString: deserializeParam(
          data['createdDtString'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PostStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PostStruct &&
        id == other.id &&
        postText == other.postText &&
        postCaption == other.postCaption &&
        postTypeId == other.postTypeId &&
        createdDt == other.createdDt &&
        shopId == other.shopId &&
        postTypeName == other.postTypeName &&
        createdDtString == other.createdDtString;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        postText,
        postCaption,
        postTypeId,
        createdDt,
        shopId,
        postTypeName,
        createdDtString
      ]);
}

PostStruct createPostStruct({
  int? id,
  String? postText,
  String? postCaption,
  int? postTypeId,
  String? createdDt,
  int? shopId,
  String? postTypeName,
  String? createdDtString,
}) =>
    PostStruct(
      id: id,
      postText: postText,
      postCaption: postCaption,
      postTypeId: postTypeId,
      createdDt: createdDt,
      shopId: shopId,
      postTypeName: postTypeName,
      createdDtString: createdDtString,
    );
