// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDisasterRecoveryConfiguration.
class const GetDisasterRecoveryConfigurationResult({
  /// Whether or not failover can be done automatically.
  final String? autoFailover,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// How aggressive the automatic failover should be.
  final String? failoverPolicy,

  /// Resource ID.
  final String? id,

  /// Location of the server that contains this disaster recovery configuration.
  final String? location,

  /// Logical name of the server.
  final String? logicalServerName,

  /// Resource name.
  final String? name,

  /// Logical name of the partner server.
  final String? partnerLogicalServerName,

  /// Id of the partner server.
  final String? partnerServerId,

  /// The role of the current server in the disaster recovery configuration.
  final String? role,

  /// The status of the disaster recovery configuration.
  final String? status,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoFailover': ?autoFailover,
      'azureApiVersion': ?azureApiVersion,
      'failoverPolicy': ?failoverPolicy,
      'id': ?id,
      'location': ?location,
      'logicalServerName': ?logicalServerName,
      'name': ?name,
      'partnerLogicalServerName': ?partnerLogicalServerName,
      'partnerServerId': ?partnerServerId,
      'role': ?role,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoFailover: pulumi.decodeOptional(
        map['autoFailover'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      failoverPolicy: pulumi.decodeOptional(
        map['failoverPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logicalServerName: pulumi.decodeOptional(
        map['logicalServerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerLogicalServerName: pulumi.decodeOptional(
        map['partnerLogicalServerName'],
        pulumi.decodeString,
      ),
      partnerServerId: pulumi.decodeOptional(
        map['partnerServerId'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
