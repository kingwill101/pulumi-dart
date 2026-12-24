// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getV2System.
class const GetV2SystemResult({
  final String? arn,

  /// Description of the system.
  final String? description,

  /// KMS key ARN.
  final String? kmsKeyId,

  /// Name of the system.
  final String? name,

  /// AWS Organizations identifier for the system.
  final String? organizationId,

  /// Organizational unit (OU) identifier for the system.
  final String? ouId,
  final String? region,

  /// Whether cross-account sharing is enabled.
  final bool? sharingEnabled,

  /// System ID for cross-account use without exposing account structure.
  final String? systemId,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'organizationId': ?organizationId,
      'ouId': ?ouId,
      'region': ?region,
      'sharingEnabled': ?sharingEnabled,
      'systemId': ?systemId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptional(
        map['organizationId'],
        pulumi.decodeString,
      ),
      ouId: pulumi.decodeOptional(map['ouId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sharingEnabled: pulumi.decodeOptional(
        map['sharingEnabled'],
        pulumi.decodeBool,
      ),
      systemId: pulumi.decodeOptional(map['systemId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
