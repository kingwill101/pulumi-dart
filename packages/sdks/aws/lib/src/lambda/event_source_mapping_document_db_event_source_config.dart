// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventSourceMappingDocumentDbEventSourceConfig({
  /// Name of the collection to consume within the database. If you do not specify a collection, Lambda consumes all collections.
  final pulumi.Input<String?>? collectionName,

  /// Name of the database to consume within the DocumentDB cluster.
  required final pulumi.Input<String> databaseName,

  /// DocumentDB behavior during document update operations. If set to `UpdateLookup`, DocumentDB sends a delta describing the changes, along with a copy of the entire document. Otherwise, DocumentDB sends only a partial document that contains the changes. Valid values: `UpdateLookup`, `Default`.
  final pulumi.Input<String?>? fullDocument,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionName': ?collectionName,
      'databaseName': databaseName,
      'fullDocument': ?fullDocument,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionName: pulumi.decodeOptionalInput(
        map['collectionName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      fullDocument: pulumi.decodeOptionalInput(
        map['fullDocument'],
        pulumi.decodeString,
      ),
    );
  }
}
