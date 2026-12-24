// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PrimaryIp resources.
class const PrimaryIpState({
  /// ID of the resource the Primary IP should be assigned to.
  final pulumi.Input<int?>? assigneeId,

  /// Type of the resource the Primary IP should be assigned to.
  final pulumi.Input<String?>? assigneeType,

  /// Whether auto delete is enabled. Setting `autoDelete` to `true` is not recommended, because if a server assigned to the managed ip is deleted, it will also delete the primary IP which will break the terraform state.
  final pulumi.Input<bool?>? autoDelete,

  /// Name of the Datacenter for the Primary IP. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-datacenters-are-there) for more details about datacenters.
  final pulumi.Input<String?>? datacenter,

  /// Whether delete protection is enabled.
  final pulumi.Input<bool?>? deleteProtection,

  /// IP address of the Primary IP.
  final pulumi.Input<String?>? ipAddress,

  /// IP network of the Primary IP for IPv6 addresses. Only set if `type` is `ipv6`.
  final pulumi.Input<String?>? ipNetwork,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Location for the Primary IP. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? location,

  /// Name of the Primary IP.
  final pulumi.Input<String?>? name,

  /// Type of the Primary IP (`ipv4` or `ipv6`).
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assigneeId': ?assigneeId,
      'assigneeType': ?assigneeType,
      'autoDelete': ?autoDelete,
      'datacenter': ?datacenter,
      'deleteProtection': ?deleteProtection,
      'ipAddress': ?ipAddress,
      'ipNetwork': ?ipNetwork,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assigneeId: pulumi.decodeOptionalInput(
        map['assigneeId'],
        pulumi.decodeInt,
      ),
      assigneeType: pulumi.decodeOptionalInput(
        map['assigneeType'],
        pulumi.decodeString,
      ),
      autoDelete: pulumi.decodeOptionalInput(
        map['autoDelete'],
        pulumi.decodeBool,
      ),
      datacenter: pulumi.decodeOptionalInput(
        map['datacenter'],
        pulumi.decodeString,
      ),
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipNetwork: pulumi.decodeOptionalInput(
        map['ipNetwork'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
