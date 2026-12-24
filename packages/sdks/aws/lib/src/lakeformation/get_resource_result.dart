// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResource.
class const GetResourceResult({
  final String? arn,

  /// Flag to enable AWS Lake Formation hybrid access permission mode.
  final bool? hybridAccessEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date and time the resource was last modified in [RFC 3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final String? lastModified,
  final String? region,

  /// Role that the resource was registered with.
  final String? roleArn,

  /// Whether the resource is a federated resource.
  final bool? withFederation,

  /// Boolean to grant the calling principal the permissions to perform all supported Lake Formation operations on the registered data location.
  final bool? withPrivilegedAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'hybridAccessEnabled': ?hybridAccessEnabled,
      'id': ?id,
      'lastModified': ?lastModified,
      'region': ?region,
      'roleArn': ?roleArn,
      'withFederation': ?withFederation,
      'withPrivilegedAccess': ?withPrivilegedAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      hybridAccessEnabled: pulumi.decodeOptional(
        map['hybridAccessEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      withFederation: pulumi.decodeOptional(
        map['withFederation'],
        pulumi.decodeBool,
      ),
      withPrivilegedAccess: pulumi.decodeOptional(
        map['withPrivilegedAccess'],
        pulumi.decodeBool,
      ),
    );
  }
}
