// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class StorageFileStruct extends BaseStruct {
  StorageFileStruct({
    int? id,
    String? fileUrl,
  })  : _id = id,
        _fileUrl = fileUrl;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "fileUrl" field.
  String? _fileUrl;
  String get fileUrl => _fileUrl ?? '';
  set fileUrl(String? val) => _fileUrl = val;

  bool hasFileUrl() => _fileUrl != null;

  static StorageFileStruct fromMap(Map<String, dynamic> data) =>
      StorageFileStruct(
        id: castToType<int>(data['id']),
        fileUrl: data['fileUrl'] as String?,
      );

  static StorageFileStruct? maybeFromMap(dynamic data) => data is Map
      ? StorageFileStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'fileUrl': _fileUrl,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'fileUrl': serializeParam(
          _fileUrl,
          ParamType.String,
        ),
      }.withoutNulls;

  static StorageFileStruct fromSerializableMap(Map<String, dynamic> data) =>
      StorageFileStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        fileUrl: deserializeParam(
          data['fileUrl'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'StorageFileStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is StorageFileStruct &&
        id == other.id &&
        fileUrl == other.fileUrl;
  }

  @override
  int get hashCode => const ListEquality().hash([id, fileUrl]);
}

StorageFileStruct createStorageFileStruct({
  int? id,
  String? fileUrl,
}) =>
    StorageFileStruct(
      id: id,
      fileUrl: fileUrl,
    );
