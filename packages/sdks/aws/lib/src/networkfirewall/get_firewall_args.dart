// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkfirewall_get_firewall_get_firewall_args_doc}
/// Arguments for getFirewall.
/// {@endtemplate}
/// {@macro pulumi_networkfirewall_get_firewall_get_firewall_args_doc}
class const GetFirewallArgs({
  /// ARN of the firewall. One or more of `arn` and `name` is required.
  final pulumi.Input<String?>? arn,

  /// Type of the firewall. Valid values: `FIREWALL`, `IGW_FIREWALL`. Set to `IGW_FIREWALL` to look up an internet gateway firewall by `name` or `arn`. When `arn` is supplied, the type must match its resource type. Defaults to `FIREWALL`.
  final pulumi.Input<String?>? firewallType,

  /// Descriptive name of the firewall. One or more of `arn` and `name` is required.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'firewallType': ?firewallType,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      firewallType: pulumi.decodeOptionalInput(
        map['firewallType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
