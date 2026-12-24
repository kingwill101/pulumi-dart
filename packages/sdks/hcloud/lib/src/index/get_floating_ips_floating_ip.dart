// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFloatingIpsFloatingIp({
  /// Whether delete protection is enabled.
  required final pulumi.Input<bool> deleteProtection,

  /// Description of the Floating IP.
  required final pulumi.Input<String> description,

  /// Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  required final pulumi.Input<String> homeLocation,

  /// ID of the Floating IP.
  required final pulumi.Input<int> id,

  /// IP address of the Floating IP.
  required final pulumi.Input<String> ipAddress,

  /// IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  required final pulumi.Input<String> ipNetwork,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the Floating IP.
  required final pulumi.Input<String> name,

  /// ID of the Server the Floating IP should be assigned to. Optional if `homeLocation` attribute is passed.
  required final pulumi.Input<int> serverId,

  /// Type of the Floating IP (`ipv4` or `ipv6`).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': deleteProtection,
      'description': description,
      'homeLocation': homeLocation,
      'id': id,
      'ipAddress': ipAddress,
      'ipNetwork': ipNetwork,
      'labels': labels,
      'name': name,
      'serverId': serverId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      homeLocation: pulumi.decodeInput(
        map['homeLocation'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipNetwork: pulumi.decodeInput(map['ipNetwork'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
