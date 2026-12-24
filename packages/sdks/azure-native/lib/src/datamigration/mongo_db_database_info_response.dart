// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_collection_info_response.dart';

/// Describes a database within a MongoDB data source
class const MongoDbDatabaseInfoResponse({
  /// The average document size, or -1 if the average size is unknown
  required final pulumi.Input<double> averageDocumentSize,

  /// A list of supported collections in a MongoDB database
  required final pulumi.Input<List<MongoDbCollectionInfoResponse>> collections,

  /// The estimated total data size, in bytes, or -1 if the size is unknown.
  required final pulumi.Input<double> dataSize,

  /// The estimated total number of documents, or -1 if the document count is unknown
  required final pulumi.Input<double> documentCount,

  /// The unqualified name of the database or collection
  required final pulumi.Input<String> name,

  /// The qualified name of the database or collection. For a collection, this is the database-qualified name.
  required final pulumi.Input<String> qualifiedName,

  /// Whether the database has sharding enabled. Note that the migration task will enable sharding on the target if necessary.
  required final pulumi.Input<bool> supportsSharding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'averageDocumentSize': averageDocumentSize,
      'collections':
          pulumi.Input.mapInputValue<
            List<MongoDbCollectionInfoResponse>,
            List<Map<String, dynamic>>
          >(
            collections,
            (value) =>
                pulumi.Input.encodeList<
                  MongoDbCollectionInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSize': dataSize,
      'documentCount': documentCount,
      'name': name,
      'qualifiedName': qualifiedName,
      'supportsSharding': supportsSharding,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      averageDocumentSize: pulumi.decodeInput(
        map['averageDocumentSize'],
        pulumi.decodeNumber,
      ),
      collections: pulumi.decodeInput(
        map['collections'],
        (value) => pulumi.decodeObjectList(
          value,
          MongoDbCollectionInfoResponse.fromMap,
        ),
      ),
      dataSize: pulumi.decodeInput(map['dataSize'], pulumi.decodeNumber),
      documentCount: pulumi.decodeInput(
        map['documentCount'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      qualifiedName: pulumi.decodeInput(
        map['qualifiedName'],
        pulumi.decodeString,
      ),
      supportsSharding: pulumi.decodeInput(
        map['supportsSharding'],
        pulumi.decodeBool,
      ),
    );
  }
}
