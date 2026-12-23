// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by getFloatingIp.
class GetFloatingIpResult {
  /// Whether delete protection is enabled.
  final bool? deleteProtection;
  /// Description of the Floating IP.
  final String? description;
  /// Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final String? homeLocation;
  /// ID of the Floating IP.
  final int? id;
  /// IP address of the Floating IP.
  final String? ipAddress;
  /// IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  final String? ipNetwork;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels;
  /// Name of the Floating IP.
  final String? name;
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final String? selector;
  /// ID of the Server the Floating IP should be assigned to. Optional if `homeLocation` attribute is passed.
  final int? serverId;
  /// Type of the Floating IP (`ipv4` or `ipv6`).
  final String? type;
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final String? withSelector;

  /// Creates a new [GetFloatingIpResult].
  /// [deleteProtection] Whether delete protection is enabled.
  /// [description] Description of the Floating IP.
  /// [homeLocation] Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  /// [id] ID of the Floating IP.
  /// [ipAddress] IP address of the Floating IP.
  /// [ipNetwork] IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  /// [labels] User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  /// [name] Name of the Floating IP.
  /// [selector] Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  /// [serverId] ID of the Server the Floating IP should be assigned to. Optional if `homeLocation` attribute is passed.
  /// [type] Type of the Floating IP (`ipv4` or `ipv6`).
  /// [withSelector] Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  const GetFloatingIpResult({
    this.deleteProtection,
    this.description,
    this.homeLocation,
    this.id,
    this.ipAddress,
    this.ipNetwork,
    this.labels,
    this.name,
    this.selector,
    this.serverId,
    this.type,
    this.withSelector,
  });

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

  factory GetFloatingIpResult.fromMap(Map<String, dynamic> map) {
    return GetFloatingIpResult(
      deleteProtection: (() { final guardedValue = map['deleteProtection']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return guardedValue as String; })(),
      homeLocation: (() { final guardedValue = map['homeLocation']; if (guardedValue == null) return null; return guardedValue as String; })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      ipAddress: (() { final guardedValue = map['ipAddress']; if (guardedValue == null) return null; return guardedValue as String; })(),
      ipNetwork: (() { final guardedValue = map['ipNetwork']; if (guardedValue == null) return null; return guardedValue as String; })(),
      labels: (() { final guardedValue = map['labels']; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return guardedValue as String; })(),
      selector: (() { final guardedValue = map['selector']; if (guardedValue == null) return null; return guardedValue as String; })(),
      serverId: (() { final guardedValue = map['serverId']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return guardedValue as String; })(),
      withSelector: (() { final guardedValue = map['withSelector']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
