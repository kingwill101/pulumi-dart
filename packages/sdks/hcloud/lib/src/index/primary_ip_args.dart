// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_primary_ip_primary_ip_args_doc}
/// The set of arguments for PrimaryIp.
/// {@endtemplate}
/// {@macro pulumi_index_primary_ip_primary_ip_args_doc}
class const PrimaryIpArgs({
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

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Location for the Primary IP. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? location,

  /// Name of the Primary IP.
  final pulumi.Input<String?>? name,

  /// Type of the Primary IP (`ipv4` or `ipv6`).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assigneeId': ?assigneeId,
      'assigneeType': ?assigneeType,
      'autoDelete': ?autoDelete,
      'datacenter': ?datacenter,
      'deleteProtection': ?deleteProtection,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'type': type,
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
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
