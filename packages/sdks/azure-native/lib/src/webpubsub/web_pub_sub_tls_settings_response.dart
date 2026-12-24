// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TLS settings for the resource
class WebPubSubTlsSettingsResponse {
  /// Request client certificate during TLS handshake if enabled. Not supported for free tier. Any input will be ignored for free tier.
  final pulumi.Input<bool?>? clientCertEnabled;

  /// Creates a new [WebPubSubTlsSettingsResponse].
  /// [clientCertEnabled] Request client certificate during TLS handshake if enabled. Not supported for free tier. Any input will be ignored for free tier.
  new({pulumi.Input<bool?>? clientCertEnabled})
    : clientCertEnabled = clientCertEnabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientCertEnabled': ?clientCertEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertEnabled: pulumi.decodeOptionalInput(
        map['clientCertEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
