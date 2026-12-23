// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetFloatingIpsFloatingIp {
  /// Whether delete protection is enabled.
  final pulumi.Input<bool> deleteProtection;
  /// Description of the Floating IP.
  final pulumi.Input<String> description;
  /// Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String> homeLocation;
  /// ID of the Floating IP.
  final pulumi.Input<int> id;
  /// IP address of the Floating IP.
  final pulumi.Input<String> ipAddress;
  /// IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  final pulumi.Input<String> ipNetwork;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>> labels;
  /// Name of the Floating IP.
  final pulumi.Input<String> name;
  /// ID of the Server the Floating IP should be assigned to. Optional if `homeLocation` attribute is passed.
  final pulumi.Input<int> serverId;
  /// Type of the Floating IP (`ipv4` or `ipv6`).
  final pulumi.Input<String> type;

  /// Creates a new [GetFloatingIpsFloatingIp].
  /// [deleteProtection] Whether delete protection is enabled.
  /// [description] Description of the Floating IP.
  /// [homeLocation] Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  /// [id] ID of the Floating IP.
  /// [ipAddress] IP address of the Floating IP.
  /// [ipNetwork] IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  /// [labels] User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  /// [name] Name of the Floating IP.
  /// [serverId] ID of the Server the Floating IP should be assigned to. Optional if `homeLocation` attribute is passed.
  /// [type] Type of the Floating IP (`ipv4` or `ipv6`).
  const GetFloatingIpsFloatingIp({
    required this.deleteProtection,
    required this.description,
    required this.homeLocation,
    required this.id,
    required this.ipAddress,
    required this.ipNetwork,
    required this.labels,
    required this.name,
    required this.serverId,
    required this.type,
  });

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

  factory GetFloatingIpsFloatingIp.fromMap(Map<String, dynamic> map) {
    return GetFloatingIpsFloatingIp(
      deleteProtection: pulumi.Input.fromValue(map['deleteProtection'] as bool),
      description: pulumi.Input.fromValue(map['description'] as String),
      homeLocation: pulumi.Input.fromValue(map['homeLocation'] as String),
      id: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['id'])),
      ipAddress: pulumi.Input.fromValue(map['ipAddress'] as String),
      ipNetwork: pulumi.Input.fromValue(map['ipNetwork'] as String),
      labels: pulumi.Input.fromValue((map['labels'] as Map).cast<String, String>()),
      name: pulumi.Input.fromValue(map['name'] as String),
      serverId: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['serverId'])),
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
