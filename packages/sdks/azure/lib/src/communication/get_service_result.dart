// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getService.
class const GetServiceResult({
  /// The location where the Communication service stores its data at rest.
  final String? dataLocation,

  /// The hostname of the Communication Service.
  final String? hostname,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The immutable resource id of the Communication Service.
  final String? immutableResourceId,
  final String? name,

  /// The primary connection string of the Communication Service.
  final String? primaryConnectionString,

  /// The primary key of the Communication Service.
  final String? primaryKey,
  final String? resourceGroupName,

  /// The secondary connection string of the Communication Service.
  final String? secondaryConnectionString,

  /// The secondary key of the Communication Service.
  final String? secondaryKey,

  /// A mapping of tags assigned to the Communication Service.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLocation': ?dataLocation,
      'hostname': ?hostname,
      'id': ?id,
      'immutableResourceId': ?immutableResourceId,
      'name': ?name,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryKey': ?primaryKey,
      'resourceGroupName': ?resourceGroupName,
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryKey': ?secondaryKey,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLocation: pulumi.decodeOptional(
        map['dataLocation'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      immutableResourceId: pulumi.decodeOptional(
        map['immutableResourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryConnectionString: pulumi.decodeOptional(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptional(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
