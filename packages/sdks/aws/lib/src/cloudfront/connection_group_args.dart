// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_group_timeouts.dart';

/// {@template pulumi_cloudfront_connection_group_connection_group_args_doc}
/// The set of arguments for ConnectionGroup.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_connection_group_connection_group_args_doc}
class const ConnectionGroupArgs({
  /// ID of the associated Anycast IP List. `ipv6Enabled` must not be set to `true` in order to set this argument
  final pulumi.Input<String?>? anycastIpListId,

  /// Whether the connection group is enabled. Default is `true`.
  final pulumi.Input<bool?>? enabled,

  /// Whether IPv6 is enabled for the connection group. Default is `false`.
  final pulumi.Input<bool?>? ipv6Enabled,

  /// Name of the connection group.
  final pulumi.Input<String?>? name,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ConnectionGroupTimeouts?>? timeouts,
  final pulumi.Input<bool?>? waitForDeployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anycastIpListId': ?anycastIpListId,
      'enabled': ?enabled,
      'ipv6Enabled': ?ipv6Enabled,
      'name': ?name,
      'tags': ?tags,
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
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      ipv6Enabled: pulumi.decodeOptionalInput(
        map['ipv6Enabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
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
