// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FloatingIp resources.
class FloatingIpState {
  /// Whether delete protection is enabled.
  final pulumi.Input<bool?>? deleteProtection;
  /// Description of the Floating IP.
  final pulumi.Input<String?>? description;
  /// Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? homeLocation;
  /// IP address of the Floating IP.
  final pulumi.Input<String?>? ipAddress;
  /// IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  final pulumi.Input<String?>? ipNetwork;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels;
  /// Name of the Floating IP.
  final pulumi.Input<String?>? name;
  /// ID of the Server the Floating IP should be assigned to. Optional if the `homeLocation` attribute is passed.
  final pulumi.Input<int?>? serverId;
  /// Type of the Floating IP (`ipv4` or `ipv6`).
  final pulumi.Input<String?>? type;

  /// Creates a new [FloatingIpState].
  /// [deleteProtection] Whether delete protection is enabled.
  /// [description] Description of the Floating IP.
  /// [homeLocation] Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  /// [ipAddress] IP address of the Floating IP.
  /// [ipNetwork] IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  /// [labels] User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  /// [name] Name of the Floating IP.
  /// [serverId] ID of the Server the Floating IP should be assigned to. Optional if the `homeLocation` attribute is passed.
  /// [type] Type of the Floating IP (`ipv4` or `ipv6`).
  const FloatingIpState({
    this.deleteProtection,
    this.description,
    this.homeLocation,
    this.ipAddress,
    this.ipNetwork,
    this.labels,
    this.name,
    this.serverId,
    this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': ?deleteProtection,
      'description': ?description,
      'homeLocation': ?homeLocation,
      'ipAddress': ?ipAddress,
      'ipNetwork': ?ipNetwork,
      'labels': ?labels,
      'name': ?name,
      'serverId': ?serverId,
      'type': ?type,
    };
  }

  factory FloatingIpState.fromMap(Map<String, dynamic> map) {
    return FloatingIpState(
      deleteProtection: (() { final guardedValue = map['deleteProtection']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      homeLocation: (() { final guardedValue = map['homeLocation']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      ipAddress: (() { final guardedValue = map['ipAddress']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      ipNetwork: (() { final guardedValue = map['ipNetwork']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      labels: (() { final guardedValue = map['labels']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      serverId: (() { final guardedValue = map['serverId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
