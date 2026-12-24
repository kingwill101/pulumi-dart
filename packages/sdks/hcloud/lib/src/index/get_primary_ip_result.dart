// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPrimaryIp.
class const GetPrimaryIpResult({
  /// ID of the resource the Primary IP is assigned to.
  final int? assigneeId,

  /// Type of the resource the Primary IP is assigned to.
  final String? assigneeType,

  /// Whether auto delete is enabled.
  final bool? autoDelete,

  /// Name of the Datacenter of the Primary IP.
  final String? datacenter,

  /// Whether delete protection is enabled.
  final bool? deleteProtection,

  /// ID of the Primary IP.
  final int? id,

  /// IP address of the Primary IP.
  final String? ipAddress,

  /// IP network of the Primary IP for IPv6 addresses. Only set if `type` is `ipv6`.
  final String? ipNetwork,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Name of the Location of the Primary IP.
  final String? location,

  /// Name of the Primary IP.
  final String? name,

  /// Type of the Primary IP (`ipv4` or `ipv6`).
  final String? type,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assigneeId': ?assigneeId,
      'assigneeType': ?assigneeType,
      'autoDelete': ?autoDelete,
      'datacenter': ?datacenter,
      'deleteProtection': ?deleteProtection,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'ipNetwork': ?ipNetwork,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'type': ?type,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assigneeId: pulumi.decodeOptional(map['assigneeId'], pulumi.decodeInt),
      assigneeType: pulumi.decodeOptional(
        map['assigneeType'],
        pulumi.decodeString,
      ),
      autoDelete: pulumi.decodeOptional(map['autoDelete'], pulumi.decodeBool),
      datacenter: pulumi.decodeOptional(map['datacenter'], pulumi.decodeString),
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      ipNetwork: pulumi.decodeOptional(map['ipNetwork'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
