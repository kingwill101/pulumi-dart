// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vector_database_config.dart';
import 'get_vector_database_endpoint.dart';

/// Result data returned by getVectorDatabase.
class const GetVectorDatabaseResult({
  /// Advanced configuration for the vector database. The structure is documented below.
  final List<GetVectorDatabaseConfig>? configs,

  /// The date and time when the vector database was created.
  final String? createdAt,

  /// The connection endpoints for the vector database. The structure is documented below.
  final List<GetVectorDatabaseEndpoint>? endpoints,

  /// The ID of the vector database.
  final String? id,

  /// The name of the vector database.
  final String? name,

  /// The UUID of the account that owns the vector database.
  final String? ownerUuid,

  /// The slug identifier for the region where the vector database is located.
  final String? region,

  /// The slug identifier representing the size of the vector database.
  final String? size,

  /// The current status of the vector database (ex. `active`).
  final String? status,

  /// A list of tag names applied to the vector database.
  final List<String>? tags,

  /// The date and time when the vector database was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs': ?switch (configs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVectorDatabaseConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVectorDatabaseEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'ownerUuid': ?ownerUuid,
      'region': ?region,
      'size': ?size,
      'status': ?status,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeOptional(
        map['configs'],
        (value) =>
            pulumi.decodeObjectList(value, GetVectorDatabaseConfig.fromMap),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, GetVectorDatabaseEndpoint.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerUuid: pulumi.decodeOptional(map['ownerUuid'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
