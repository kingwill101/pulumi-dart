// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GoogleTagGateway resources.
class const GoogleTagGatewayState({
  /// Enables or disables Google Tag Gateway for this zone.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the endpoint path for proxying Google Tag Manager requests. Use an absolute path starting with '/', with no nested paths and alphanumeric characters only (e.g. /metrics).
  final pulumi.Input<String?>? endpoint,

  /// Deprecated. This value is stored but has no effect on traffic. Optional in requests: if omitted, the previously stored value is kept. Responses always include it.
  final pulumi.Input<bool?>? hideOriginalIp,

  /// Specify the Google Tag Manager container or measurement ID (e.g. GTM-XXXXXXX or G-XXXXXXXXXX).
  final pulumi.Input<String?>? measurementId,

  /// Set up the associated Google Tag on the zone automatically when enabled.
  final pulumi.Input<bool?>? setUpTag,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'endpoint': ?endpoint,
      'hideOriginalIp': ?hideOriginalIp,
      'measurementId': ?measurementId,
      'setUpTag': ?setUpTag,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      hideOriginalIp: pulumi.decodeOptionalInput(
        map['hideOriginalIp'],
        pulumi.decodeBool,
      ),
      measurementId: pulumi.decodeOptionalInput(
        map['measurementId'],
        pulumi.decodeString,
      ),
      setUpTag: pulumi.decodeOptionalInput(map['setUpTag'], pulumi.decodeBool),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
