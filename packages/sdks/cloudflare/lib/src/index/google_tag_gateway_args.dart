// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_google_tag_gateway_google_tag_gateway_args_doc}
/// The set of arguments for GoogleTagGateway.
/// {@endtemplate}
/// {@macro pulumi_index_google_tag_gateway_google_tag_gateway_args_doc}
class const GoogleTagGatewayArgs({
  /// Enables or disables Google Tag Gateway for this zone.
  required final pulumi.Input<bool> enabled,

  /// Specifies the endpoint path for proxying Google Tag Manager requests. Use an absolute path starting with '/', with no nested paths and alphanumeric characters only (e.g. /metrics).
  required final pulumi.Input<String> endpoint,

  /// Deprecated. This value is stored but has no effect on traffic. Optional in requests: if omitted, the previously stored value is kept. Responses always include it.
  final pulumi.Input<bool?>? hideOriginalIp,

  /// Specify the Google Tag Manager container or measurement ID (e.g. GTM-XXXXXXX or G-XXXXXXXXXX).
  required final pulumi.Input<String> measurementId,

  /// Set up the associated Google Tag on the zone automatically when enabled.
  final pulumi.Input<bool?>? setUpTag,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'endpoint': endpoint,
      'hideOriginalIp': ?hideOriginalIp,
      'measurementId': measurementId,
      'setUpTag': ?setUpTag,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      hideOriginalIp: pulumi.decodeOptionalInput(
        map['hideOriginalIp'],
        pulumi.decodeBool,
      ),
      measurementId: pulumi.decodeInput(
        map['measurementId'],
        pulumi.decodeString,
      ),
      setUpTag: pulumi.decodeOptionalInput(map['setUpTag'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
