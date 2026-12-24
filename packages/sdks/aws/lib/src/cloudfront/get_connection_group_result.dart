// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConnectionGroup.
class const GetConnectionGroupResult({
  /// ID of the anycast IP list associated with this connection group, if any.
  final String? anycastIpListId,

  /// ARN for the connection group.
  final String? arn,

  /// Whether the connection group is enabled.
  final bool? enabled,

  /// Current version of the connection group's information. For example:
  /// `E2QWRUHAPOMQZL`.
  final String? etag,
  final String? id,
  final bool? ipv6Enabled,

  /// Whether the connection group is the default connection group for the distribution tenants.
  final bool? isDefault,

  /// Date and time the connection group was last modified.
  final String? lastModifiedTime,

  /// name of the connection group.
  final String? name,
  final String? routingEndpoint,

  /// Current status of the connection group. `Deployed` if the
  /// connection group's information is fully propagated throughout the Amazon
  /// CloudFront system.
  final String? status,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anycastIpListId': ?anycastIpListId,
      'arn': ?arn,
      'enabled': ?enabled,
      'etag': ?etag,
      'id': ?id,
      'ipv6Enabled': ?ipv6Enabled,
      'isDefault': ?isDefault,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'routingEndpoint': ?routingEndpoint,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anycastIpListId: pulumi.decodeOptional(
        map['anycastIpListId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6Enabled: pulumi.decodeOptional(map['ipv6Enabled'], pulumi.decodeBool),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      routingEndpoint: pulumi.decodeOptional(
        map['routingEndpoint'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
