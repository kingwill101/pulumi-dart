// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDeviceDefaultProfileGlobalAcceleration({
  /// Whether WARP users may manually override the automatic Global Acceleration decision. Defaults to true when not provided.
  final pulumi.Input<bool?>? allowManualOverride,

  /// IP:port entries for the API endpoints.
  required final pulumi.Input<List<String>> apiEndpoints,

  /// Automatically switch Global Acceleration regions based on device location. Defaults to false when not provided.
  final pulumi.Input<bool?>? autoswitch,

  /// Global acceleration settings are used only when "enabled".
  required final pulumi.Input<bool> enabled,

  /// IP:port entries for the MASQUE tunnel endpoints. Either wireguard*endpoints or masque*endpoints must be provided.
  required final pulumi.Input<List<String>> masqueEndpoints,

  /// IP:port entries for the WireGuard tunnel endpoints. Either wireguard*endpoints or masque*endpoints must be provided.
  required final pulumi.Input<List<String>> wireguardEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowManualOverride': ?allowManualOverride,
      'apiEndpoints': apiEndpoints,
      'autoswitch': ?autoswitch,
      'enabled': enabled,
      'masqueEndpoints': masqueEndpoints,
      'wireguardEndpoints': wireguardEndpoints,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowManualOverride: pulumi.decodeOptionalInput(
        map['allowManualOverride'],
        pulumi.decodeBool,
      ),
      apiEndpoints: pulumi.decodeInput(
        map['apiEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoswitch: pulumi.decodeOptionalInput(
        map['autoswitch'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      masqueEndpoints: pulumi.decodeInput(
        map['masqueEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      wireguardEndpoints: pulumi.decodeInput(
        map['wireguardEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
