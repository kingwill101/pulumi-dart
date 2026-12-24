// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFloatingIp.
class const GetFloatingIpResult({
  /// Whether delete protection is enabled.
  final bool? deleteProtection,

  /// Description of the Floating IP.
  final String? description,

  /// Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final String? homeLocation,

  /// ID of the Floating IP.
  final int? id,

  /// IP address of the Floating IP.
  final String? ipAddress,

  /// IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  final String? ipNetwork,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Name of the Floating IP.
  final String? name,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final String? selector,

  /// ID of the Server the Floating IP should be assigned to. Optional if `homeLocation` attribute is passed.
  final int? serverId,

  /// Type of the Floating IP (`ipv4` or `ipv6`).
  final String? type,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': ?deleteProtection,
      'description': ?description,
      'homeLocation': ?homeLocation,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'ipNetwork': ?ipNetwork,
      'labels': ?labels,
      'name': ?name,
      'selector': ?selector,
      'serverId': ?serverId,
      'type': ?type,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      homeLocation: pulumi.decodeOptional(
        map['homeLocation'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      ipNetwork: pulumi.decodeOptional(map['ipNetwork'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      selector: pulumi.decodeOptional(map['selector'], pulumi.decodeString),
      serverId: pulumi.decodeOptional(map['serverId'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
