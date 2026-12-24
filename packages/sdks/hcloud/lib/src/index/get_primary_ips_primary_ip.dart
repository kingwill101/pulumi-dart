// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPrimaryIpsPrimaryIp({
  /// ID of the resource the Primary IP is assigned to.
  required final pulumi.Input<int> assigneeId,

  /// Type of the resource the Primary IP is assigned to.
  required final pulumi.Input<String> assigneeType,

  /// Whether auto delete is enabled.
  required final pulumi.Input<bool> autoDelete,

  /// Name of the Datacenter of the Primary IP.
  required final pulumi.Input<String> datacenter,

  /// Whether delete protection is enabled.
  required final pulumi.Input<bool> deleteProtection,

  /// ID of the Primary IP.
  required final pulumi.Input<int> id,

  /// IP address of the Primary IP.
  required final pulumi.Input<String> ipAddress,

  /// IP network of the Primary IP for IPv6 addresses. Only set if `type` is `ipv6`.
  required final pulumi.Input<String> ipNetwork,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the Location of the Primary IP.
  required final pulumi.Input<String> location,

  /// Name of the Primary IP.
  required final pulumi.Input<String> name,

  /// Type of the Primary IP (`ipv4` or `ipv6`).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assigneeId': assigneeId,
      'assigneeType': assigneeType,
      'autoDelete': autoDelete,
      'datacenter': datacenter,
      'deleteProtection': deleteProtection,
      'id': id,
      'ipAddress': ipAddress,
      'ipNetwork': ipNetwork,
      'labels': labels,
      'location': location,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assigneeId: pulumi.decodeInput(map['assigneeId'], pulumi.decodeInt),
      assigneeType: pulumi.decodeInput(
        map['assigneeType'],
        pulumi.decodeString,
      ),
      autoDelete: pulumi.decodeInput(map['autoDelete'], pulumi.decodeBool),
      datacenter: pulumi.decodeInput(map['datacenter'], pulumi.decodeString),
      deleteProtection: pulumi.decodeInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipNetwork: pulumi.decodeInput(map['ipNetwork'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
