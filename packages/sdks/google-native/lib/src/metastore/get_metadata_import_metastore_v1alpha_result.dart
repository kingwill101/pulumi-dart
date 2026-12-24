// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_dump_response_metastore_v1alpha.dart';

/// Result data returned by getMetadataImport.
class const GetMetadataImportMetastoreV1alphaResult({
  /// The time when the metadata import was started.
  final String? createTime,

  /// Immutable. A database dump from a pre-existing metastore's database.
  final DatabaseDumpResponseMetastoreV1alpha? databaseDump,

  /// The description of the metadata import.
  final String? description,

  /// The time when the metadata import finished.
  final String? endTime,

  /// Immutable. The relative resource name of the metadata import, of the form:projects/{project_number}/locations/{location_id}/services/{service_id}/metadataImports/{metadata_import_id}.
  final String? name,

  /// The current state of the metadata import.
  final String? state,

  /// The time when the metadata import was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'databaseDump': ?databaseDump?.toMap(),
      'description': ?description,
      'endTime': ?endTime,
      'name': ?name,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      databaseDump: pulumi.decodeNullableObject(
        map['databaseDump'],
        DatabaseDumpResponseMetastoreV1alpha.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
