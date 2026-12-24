// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_shard_key_info_response.dart';

/// Describes a supported collection within a MongoDB database
class const MongoDbCollectionInfoResponse({
  /// The average document size, or -1 if the average size is unknown
  required final pulumi.Input<double> averageDocumentSize,

  /// The estimated total data size, in bytes, or -1 if the size is unknown.
  required final pulumi.Input<double> dataSize,

  /// The name of the database containing the collection
  required final pulumi.Input<String> databaseName,

  /// The estimated total number of documents, or -1 if the document count is unknown
  required final pulumi.Input<double> documentCount,

  /// Whether the collection is a capped collection (i.e. whether it has a fixed size and acts like a circular buffer)
  required final pulumi.Input<bool> isCapped,

  /// Whether the collection is system collection
  required final pulumi.Input<bool> isSystemCollection,

  /// Whether the collection is a view of another collection
  required final pulumi.Input<bool> isView,

  /// The unqualified name of the database or collection
  required final pulumi.Input<String> name,

  /// The qualified name of the database or collection. For a collection, this is the database-qualified name.
  required final pulumi.Input<String> qualifiedName,

  /// The shard key on the collection, or null if the collection is not sharded
  final pulumi.Input<MongoDbShardKeyInfoResponse?>? shardKey,

  /// Whether the database has sharding enabled. Note that the migration task will enable sharding on the target if necessary.
  required final pulumi.Input<bool> supportsSharding,

  /// The name of the collection that this is a view of, if IsView is true
  final pulumi.Input<String?>? viewOf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'averageDocumentSize': averageDocumentSize,
      'dataSize': dataSize,
      'databaseName': databaseName,
      'documentCount': documentCount,
      'isCapped': isCapped,
      'isSystemCollection': isSystemCollection,
      'isView': isView,
      'name': name,
      'qualifiedName': qualifiedName,
      'shardKey':
          ?pulumi.Input.mapOptionalInputValue<
            MongoDbShardKeyInfoResponse,
            Map<String, dynamic>
          >(shardKey, (value) => value.toMap()),
      'supportsSharding': supportsSharding,
      'viewOf': ?viewOf,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      averageDocumentSize: pulumi.decodeInput(
        map['averageDocumentSize'],
        pulumi.decodeNumber,
      ),
      dataSize: pulumi.decodeInput(map['dataSize'], pulumi.decodeNumber),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      documentCount: pulumi.decodeInput(
        map['documentCount'],
        pulumi.decodeNumber,
      ),
      isCapped: pulumi.decodeInput(map['isCapped'], pulumi.decodeBool),
      isSystemCollection: pulumi.decodeInput(
        map['isSystemCollection'],
        pulumi.decodeBool,
      ),
      isView: pulumi.decodeInput(map['isView'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      qualifiedName: pulumi.decodeInput(
        map['qualifiedName'],
        pulumi.decodeString,
      ),
      shardKey: pulumi.decodeOptionalObjectInput(
        map['shardKey'],
        MongoDbShardKeyInfoResponse.fromMap,
      ),
      supportsSharding: pulumi.decodeInput(
        map['supportsSharding'],
        pulumi.decodeBool,
      ),
      viewOf: pulumi.decodeOptionalInput(map['viewOf'], pulumi.decodeString),
    );
  }
}
