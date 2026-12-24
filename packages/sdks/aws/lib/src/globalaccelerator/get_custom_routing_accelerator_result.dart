// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_routing_accelerator_attribute.dart';
import 'get_custom_routing_accelerator_ip_set.dart';

/// Result data returned by getCustomRoutingAccelerator.
class const GetCustomRoutingAcceleratorResult({
  final String? arn,

  /// Attributes of the accelerator. See `attributes` below.
  final List<GetCustomRoutingAcceleratorAttribute>? attributes,

  /// DNS name of the accelerator. For example, `a5d53ff5ee6bca4ce.awsglobalaccelerator.com`.
  final String? dnsName,

  /// Whether the accelerator is enabled.
  final bool? enabled,

  /// Global Accelerator Route 53 zone ID used to route an [Alias Resource Record Set](https://docs.aws.amazon.com/Route53/latest/APIReference/API_AliasTarget.html) to the accelerator.
  final String? hostedZoneId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Value for the address type.
  final String? ipAddressType,

  /// IP address set associated with the accelerator. See `ipSets` below.
  final List<GetCustomRoutingAcceleratorIpSet>? ipSets,
  final String? name,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attributes': ?switch (attributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomRoutingAcceleratorAttribute,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dnsName': ?dnsName,
      'enabled': ?enabled,
      'hostedZoneId': ?hostedZoneId,
      'id': ?id,
      'ipAddressType': ?ipAddressType,
      'ipSets': ?switch (ipSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomRoutingAcceleratorIpSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomRoutingAcceleratorAttribute.fromMap,
        ),
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      hostedZoneId: pulumi.decodeOptional(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddressType: pulumi.decodeOptional(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ipSets: pulumi.decodeOptional(
        map['ipSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomRoutingAcceleratorIpSet.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
