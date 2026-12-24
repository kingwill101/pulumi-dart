// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReplicationLink.
class const GetReplicationLinkResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Whether the user is currently allowed to terminate the link.
  final bool? isTerminationAllowed,

  /// Link type (GEO, NAMED, STANDBY). Update operation does not support NAMED.
  final String? linkType,

  /// Resource name.
  final String? name,

  /// Resource partner database.
  final String? partnerDatabase,

  /// Resource partner database Id.
  final String? partnerDatabaseId,

  /// Resource partner location.
  final String? partnerLocation,

  /// Partner replication role.
  final String? partnerRole,

  /// Resource partner server.
  final String? partnerServer,

  /// Seeding completion percentage for the link.
  final int? percentComplete,

  /// Replication mode.
  final String? replicationMode,

  /// Replication state (PENDING, SEEDING, CATCHUP, SUSPENDED).
  final String? replicationState,

  /// Local replication role.
  final String? role,

  /// Time at which the link was created.
  final String? startTime,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'isTerminationAllowed': ?isTerminationAllowed,
      'linkType': ?linkType,
      'name': ?name,
      'partnerDatabase': ?partnerDatabase,
      'partnerDatabaseId': ?partnerDatabaseId,
      'partnerLocation': ?partnerLocation,
      'partnerRole': ?partnerRole,
      'partnerServer': ?partnerServer,
      'percentComplete': ?percentComplete,
      'replicationMode': ?replicationMode,
      'replicationState': ?replicationState,
      'role': ?role,
      'startTime': ?startTime,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isTerminationAllowed: pulumi.decodeOptional(
        map['isTerminationAllowed'],
        pulumi.decodeBool,
      ),
      linkType: pulumi.decodeOptional(map['linkType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerDatabase: pulumi.decodeOptional(
        map['partnerDatabase'],
        pulumi.decodeString,
      ),
      partnerDatabaseId: pulumi.decodeOptional(
        map['partnerDatabaseId'],
        pulumi.decodeString,
      ),
      partnerLocation: pulumi.decodeOptional(
        map['partnerLocation'],
        pulumi.decodeString,
      ),
      partnerRole: pulumi.decodeOptional(
        map['partnerRole'],
        pulumi.decodeString,
      ),
      partnerServer: pulumi.decodeOptional(
        map['partnerServer'],
        pulumi.decodeString,
      ),
      percentComplete: pulumi.decodeOptional(
        map['percentComplete'],
        pulumi.decodeInt,
      ),
      replicationMode: pulumi.decodeOptional(
        map['replicationMode'],
        pulumi.decodeString,
      ),
      replicationState: pulumi.decodeOptional(
        map['replicationState'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
