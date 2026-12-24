// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_routing_accelerator_attributes.dart';
import 'custom_routing_accelerator_ip_set.dart';

/// Input properties used for looking up and filtering CustomRoutingAccelerator resources.
class const CustomRoutingAcceleratorState({
  /// ARN of the custom accelerator.
  final pulumi.Input<String?>? arn,

  /// Configuration block with accelerator attributes. See `attributes` below.
  final pulumi.Input<CustomRoutingAcceleratorAttributes?>? attributes,

  /// DNS name of the accelerator. For example, `a5d53ff5ee6bca4ce.awsglobalaccelerator.com`.
  final pulumi.Input<String?>? dnsName,

  /// Whether the accelerator is enabled. Defaults to `true`. Valid values: `true`, `false`.
  final pulumi.Input<bool?>? enabled,

  /// Global Accelerator Route 53 zone ID used to route an [Alias Resource Record Set](https://docs.aws.amazon.com/Route53/latest/APIReference/API_AliasTarget.html) to the accelerator. This is an alias for the zone ID `Z2BJ6XQ5FK7U4H`.
  final pulumi.Input<String?>? hostedZoneId,

  /// IP address type that an accelerator supports. For a custom routing accelerator, the value must be `"IPV4"`.
  final pulumi.Input<String?>? ipAddressType,

  /// IP addresses to use for BYOIP accelerators. If not specified, the service assigns IP addresses. Valid values: 1 or 2 IPv4 addresses.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// IP address set associated with the accelerator. See `ipSets` below.
  final pulumi.Input<List<CustomRoutingAcceleratorIpSet>?>? ipSets,

  /// Name of a custom routing accelerator.
  final pulumi.Input<String?>? name,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            CustomRoutingAcceleratorAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'dnsName': ?dnsName,
      'enabled': ?enabled,
      'hostedZoneId': ?hostedZoneId,
      'ipAddressType': ?ipAddressType,
      'ipAddresses': ?ipAddresses,
      'ipSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomRoutingAcceleratorIpSet>,
            List<Map<String, dynamic>>
          >(
            ipSets,
            (value) =>
                pulumi.Input.encodeList<
                  CustomRoutingAcceleratorIpSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        CustomRoutingAcceleratorAttributes.fromMap,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipSets: pulumi.decodeOptionalInput(
        map['ipSets'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRoutingAcceleratorIpSet.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
