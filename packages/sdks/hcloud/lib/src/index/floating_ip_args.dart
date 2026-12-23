// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_floating_ip_floating_ip_args_doc}
/// The set of arguments for FloatingIp.
/// {@endtemplate}
/// {@macro pulumi_index_floating_ip_floating_ip_args_doc}
class FloatingIpArgs {
  /// Whether delete protection is enabled.
  final pulumi.Input<bool?>? deleteProtection;
  /// Description of the Floating IP.
  final pulumi.Input<String?>? description;
  /// Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? homeLocation;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels;
  /// Name of the Floating IP.
  final pulumi.Input<String?>? name;
  /// ID of the Server the Floating IP should be assigned to. Optional if the `homeLocation` attribute is passed.
  final pulumi.Input<int?>? serverId;
  /// Type of the Floating IP (`ipv4` or `ipv6`).
  final pulumi.Input<String> type;

  /// Creates a new [FloatingIpArgs].
  /// [deleteProtection] Whether delete protection is enabled.
  /// [description] Description of the Floating IP.
  /// [homeLocation] Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  /// [labels] User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  /// [name] Name of the Floating IP.
  /// [serverId] ID of the Server the Floating IP should be assigned to. Optional if the `homeLocation` attribute is passed.
  /// [type] Type of the Floating IP (`ipv4` or `ipv6`).
  const FloatingIpArgs({
    this.deleteProtection,
    this.description,
    this.homeLocation,
    this.labels,
    this.name,
    this.serverId,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': ?deleteProtection,
      'description': ?description,
      'homeLocation': ?homeLocation,
      'labels': ?labels,
      'name': ?name,
      'serverId': ?serverId,
      'type': type,
    };
  }

  factory FloatingIpArgs.fromMap(Map<String, dynamic> map) {
    return FloatingIpArgs(
      deleteProtection: (() { final guardedValue = map['deleteProtection']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      homeLocation: (() { final guardedValue = map['homeLocation']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      labels: (() { final guardedValue = map['labels']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      serverId: (() { final guardedValue = map['serverId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
