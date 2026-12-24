// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vector_database_config.dart';
import 'vector_database_endpoint.dart';

/// Input properties used for looking up and filtering VectorDatabase resources.
class const VectorDatabaseState({
  /// Advanced configuration for the vector database. The structure is documented below.
  final pulumi.Input<VectorDatabaseConfig?>? config,

  /// The date and time when the vector database was created.
  final pulumi.Input<String?>? createdAt,

  /// The connection endpoints for the vector database. The structure is documented below.
  final pulumi.Input<List<VectorDatabaseEndpoint>?>? endpoints,

  /// The name of the vector database. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The UUID of the account that owns the vector database.
  final pulumi.Input<String?>? ownerUuid,

  /// The ID of the project that the vector database is assigned to. If excluded, the database will be assigned to your default project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The slug identifier for the region where the vector database will be created (ex. `nyc1`). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? region,

  /// The slug identifier representing the size of the vector database (ex. `db-s-1vcpu-1gb`).
  final pulumi.Input<String?>? size,

  /// The current status of the vector database (ex. `active`).
  final pulumi.Input<String?>? status,

  /// A list of tag names to be applied to the vector database.
  final pulumi.Input<List<String>?>? tags,

  /// The date and time when the vector database was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            VectorDatabaseConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<VectorDatabaseEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  VectorDatabaseEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'ownerUuid': ?ownerUuid,
      'projectId': ?projectId,
      'region': ?region,
      'size': ?size,
      'status': ?status,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        VectorDatabaseConfig.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, VectorDatabaseEndpoint.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerUuid: pulumi.decodeOptionalInput(
        map['ownerUuid'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
