// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FloatingIp resources.
class const FloatingIpState({
  /// Whether delete protection is enabled.
  final pulumi.Input<bool?>? deleteProtection,

  /// Description of the Floating IP.
  final pulumi.Input<String?>? description,

  /// Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? homeLocation,

  /// IP address of the Floating IP.
  final pulumi.Input<String?>? ipAddress,

  /// IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  final pulumi.Input<String?>? ipNetwork,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Floating IP.
  final pulumi.Input<String?>? name,

  /// ID of the Server the Floating IP should be assigned to. Optional if the `homeLocation` attribute is passed.
  final pulumi.Input<int?>? serverId,

  /// Type of the Floating IP (`ipv4` or `ipv6`).
  final pulumi.Input<String?>? type,
}) {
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      homeLocation: pulumi.decodeOptionalInput(
        map['homeLocation'],
        pulumi.decodeString,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
