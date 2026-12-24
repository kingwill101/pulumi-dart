// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_system.dart';
import 'entity_type.dart';
import 'google_cloud_dataplex_v1_schema.dart';
import 'google_cloud_dataplex_v1_storage_format.dart';

/// {@template pulumi_dataplex_v1_entity_args_doc}
/// The set of arguments for Entity.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_entity_args_doc}
class const EntityArgs({
  /// Immutable. The ID of the asset associated with the storage location containing the entity data. The entity must be with in the same zone with the asset.
  required final pulumi.Input<String> asset,

  /// Immutable. The storage path of the entity data. For Cloud Storage data, this is the fully-qualified path to the entity, such as gs://bucket/path/to/data. For BigQuery data, this is the name of the table resource, such as projects/project_id/datasets/dataset_id/tables/table_id.
  required final pulumi.Input<String> dataPath,

  /// Optional. The set of items within the data path constituting the data in the entity, represented as a glob path. Example: gs://bucket/path/to/data/**/*.csv.
  final pulumi.Input<String?>? dataPathPattern,

  /// Optional. User friendly longer description text. Must be shorter than or equal to 1024 characters.
  final pulumi.Input<String?>? description,

  /// Optional. Display name must be shorter than or equal to 256 characters.
  final pulumi.Input<String?>? displayName,

  /// Optional. The etag associated with the entity, which can be retrieved with a GetEntity request. Required for update and delete requests.
  final pulumi.Input<String?>? etag,

  /// Identifies the storage format of the entity data. It does not apply to entities with data stored in BigQuery.
  required final pulumi.Input<GoogleCloudDataplexV1StorageFormat> format,

  /// A user-provided entity ID. It is mutable, and will be used as the published table name. Specifying a new ID in an update entity request will override the existing value. The ID must contain only letters (a-z, A-Z), numbers (0-9), and underscores, and consist of 256 or fewer characters.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> lakeId,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// The description of the data structure and layout. The schema is not included in list responses. It is only included in SCHEMA and FULL entity views of a GetEntity response.
  required final pulumi.Input<GoogleCloudDataplexV1Schema> schema,

  /// Immutable. Identifies the storage system of the entity data.
  required final pulumi.Input<EntitySystem> system,

  /// Immutable. The type of entity.
  required final pulumi.Input<EntityType> type,
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asset': asset,
      'dataPath': dataPath,
      'dataPathPattern': ?dataPathPattern,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'format':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1StorageFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'id': id,
      'lakeId': lakeId,
      'location': ?location,
      'project': ?project,
      'schema':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1Schema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'system': pulumi.Input.mapInputValue<EntitySystem, String>(
        system,
        (value) => value.wireValue,
      ),
      'type': pulumi.Input.mapInputValue<EntityType, String>(
        type,
        (value) => value.wireValue,
      ),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asset: pulumi.decodeInput(map['asset'], pulumi.decodeString),
      dataPath: pulumi.decodeInput(map['dataPath'], pulumi.decodeString),
      dataPathPattern: pulumi.decodeOptionalInput(
        map['dataPathPattern'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      format: pulumi.decodeObjectInput(
        map['format'],
        GoogleCloudDataplexV1StorageFormat.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lakeId: pulumi.decodeInput(map['lakeId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        GoogleCloudDataplexV1Schema.fromMap,
      ),
      system: pulumi.decodeEnumInput(map['system'], EntitySystem.fromValue),
      type: pulumi.decodeEnumInput(map['type'], EntityType.fromValue),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
