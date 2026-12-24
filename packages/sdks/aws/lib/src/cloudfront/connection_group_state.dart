// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_group_timeouts.dart';

/// Input properties used for looking up and filtering ConnectionGroup resources.
class const ConnectionGroupState({
  /// ID of the associated Anycast IP List. `ipv6Enabled` must not be set to `true` in order to set this argument
  final pulumi.Input<String?>? anycastIpListId,

  /// ARN of the connection group.
  final pulumi.Input<String?>? arn,

  /// Whether the connection group is enabled. Default is `true`.
  final pulumi.Input<bool?>? enabled,

  /// Current version of the connection group.
  final pulumi.Input<String?>? etag,

  /// Whether IPv6 is enabled for the connection group. Default is `false`.
  final pulumi.Input<bool?>? ipv6Enabled,

  /// Whether the connection group is the default connection group for the distribution tenants.
  final pulumi.Input<bool?>? isDefault,

  /// Date and time when the connection group was last modified.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Name of the connection group.
  final pulumi.Input<String?>? name,

  /// The routing endpoint (also known as the DNS name) that is assigned to the connection group, such as d111111abcdef8.cloudfront.net.
  final pulumi.Input<String?>? routingEndpoint,

  /// Current status of the connection group.
  final pulumi.Input<String?>? status,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ConnectionGroupTimeouts?>? timeouts,
  final pulumi.Input<bool?>? waitForDeployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anycastIpListId': ?anycastIpListId,
      'arn': ?arn,
      'enabled': ?enabled,
      'etag': ?etag,
      'ipv6Enabled': ?ipv6Enabled,
      'isDefault': ?isDefault,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'routingEndpoint': ?routingEndpoint,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionGroupTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'waitForDeployment': ?waitForDeployment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anycastIpListId: pulumi.decodeOptionalInput(
        map['anycastIpListId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      ipv6Enabled: pulumi.decodeOptionalInput(
        map['ipv6Enabled'],
        pulumi.decodeBool,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routingEndpoint: pulumi.decodeOptionalInput(
        map['routingEndpoint'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ConnectionGroupTimeouts.fromMap,
      ),
      waitForDeployment: pulumi.decodeOptionalInput(
        map['waitForDeployment'],
        pulumi.decodeBool,
      ),
    );
  }
}
