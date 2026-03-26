// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ArticleStruct extends BaseStruct {
  ArticleStruct({
    int? id,
    String? name,
    String? shortName,
    String? description,
    int? shopId,
    String? imageUrl1,
    bool? isFavorite,
    String? price,
    String? articul,
    String? category,
    String? size,
  })  : _id = id,
        _name = name,
        _shortName = shortName,
        _description = description,
        _shopId = shopId,
        _imageUrl1 = imageUrl1,
        _isFavorite = isFavorite,
        _price = price,
        _articul = articul,
        _category = category,
        _size = size;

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

  // "shortName" field.
  String? _shortName;
  String get shortName => _shortName ?? '';
  set shortName(String? val) => _shortName = val;

  bool hasShortName() => _shortName != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "shopId" field.
  int? _shopId;
  int get shopId => _shopId ?? 0;
  set shopId(int? val) => _shopId = val;

  void incrementShopId(int amount) => shopId = shopId + amount;

  bool hasShopId() => _shopId != null;

  // "imageUrl1" field.
  String? _imageUrl1;
  String get imageUrl1 => _imageUrl1 ?? '';
  set imageUrl1(String? val) => _imageUrl1 = val;

  bool hasImageUrl1() => _imageUrl1 != null;

  // "isFavorite" field.
  bool? _isFavorite;
  bool get isFavorite => _isFavorite ?? false;
  set isFavorite(bool? val) => _isFavorite = val;

  bool hasIsFavorite() => _isFavorite != null;

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  set price(String? val) => _price = val;

  bool hasPrice() => _price != null;

  // "articul" field.
  String? _articul;
  String get articul => _articul ?? '';
  set articul(String? val) => _articul = val;

  bool hasArticul() => _articul != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  set category(String? val) => _category = val;

  bool hasCategory() => _category != null;

  // "size" field.
  String? _size;
  String get size => _size ?? '';
  set size(String? val) => _size = val;

  bool hasSize() => _size != null;

  static ArticleStruct fromMap(Map<String, dynamic> data) => ArticleStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        shortName: data['shortName'] as String?,
        description: data['description'] as String?,
        shopId: castToType<int>(data['shopId']),
        imageUrl1: data['imageUrl1'] as String?,
        isFavorite: data['isFavorite'] as bool?,
        price: data['price'] as String?,
        articul: data['articul'] as String?,
        category: data['category'] as String?,
        size: data['size'] as String?,
      );

  static ArticleStruct? maybeFromMap(dynamic data) =>
      data is Map ? ArticleStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'shortName': _shortName,
        'description': _description,
        'shopId': _shopId,
        'imageUrl1': _imageUrl1,
        'isFavorite': _isFavorite,
        'price': _price,
        'articul': _articul,
        'category': _category,
        'size': _size,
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
        'shortName': serializeParam(
          _shortName,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'shopId': serializeParam(
          _shopId,
          ParamType.int,
        ),
        'imageUrl1': serializeParam(
          _imageUrl1,
          ParamType.String,
        ),
        'isFavorite': serializeParam(
          _isFavorite,
          ParamType.bool,
        ),
        'price': serializeParam(
          _price,
          ParamType.String,
        ),
        'articul': serializeParam(
          _articul,
          ParamType.String,
        ),
        'category': serializeParam(
          _category,
          ParamType.String,
        ),
        'size': serializeParam(
          _size,
          ParamType.String,
        ),
      }.withoutNulls;

  static ArticleStruct fromSerializableMap(Map<String, dynamic> data) =>
      ArticleStruct(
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
        shortName: deserializeParam(
          data['shortName'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        shopId: deserializeParam(
          data['shopId'],
          ParamType.int,
          false,
        ),
        imageUrl1: deserializeParam(
          data['imageUrl1'],
          ParamType.String,
          false,
        ),
        isFavorite: deserializeParam(
          data['isFavorite'],
          ParamType.bool,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.String,
          false,
        ),
        articul: deserializeParam(
          data['articul'],
          ParamType.String,
          false,
        ),
        category: deserializeParam(
          data['category'],
          ParamType.String,
          false,
        ),
        size: deserializeParam(
          data['size'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ArticleStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ArticleStruct &&
        id == other.id &&
        name == other.name &&
        shortName == other.shortName &&
        description == other.description &&
        shopId == other.shopId &&
        imageUrl1 == other.imageUrl1 &&
        isFavorite == other.isFavorite &&
        price == other.price &&
        articul == other.articul &&
        category == other.category &&
        size == other.size;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        name,
        shortName,
        description,
        shopId,
        imageUrl1,
        isFavorite,
        price,
        articul,
        category,
        size
      ]);
}

ArticleStruct createArticleStruct({
  int? id,
  String? name,
  String? shortName,
  String? description,
  int? shopId,
  String? imageUrl1,
  bool? isFavorite,
  String? price,
  String? articul,
  String? category,
  String? size,
}) =>
    ArticleStruct(
      id: id,
      name: name,
      shortName: shortName,
      description: description,
      shopId: shopId,
      imageUrl1: imageUrl1,
      isFavorite: isFavorite,
      price: price,
      articul: articul,
      category: category,
      size: size,
    );
