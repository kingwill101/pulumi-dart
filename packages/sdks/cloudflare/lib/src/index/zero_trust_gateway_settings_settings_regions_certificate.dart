// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ZeroTrustGatewaySettingsSettingsRegionsCertificate {
  /// Specify the UUID of the certificate used for interception. Ensure the certificate is available at the edge(previously called 'active'). A nil UUID directs Cloudflare to use the Root CA.
  final pulumi.Input<String> id;

  /// Creates a new [ZeroTrustGatewaySettingsSettingsRegionsCertificate].
  /// [id] Specify the UUID of the certificate used for interception. Ensure the certificate is available at the edge(previously called 'active'). A nil UUID directs Cloudflare to use the Root CA.
  const ZeroTrustGatewaySettingsSettingsRegionsCertificate({
    required this.id,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
    };
  }

  factory ZeroTrustGatewaySettingsSettingsRegionsCertificate.fromMap(Map<String, dynamic> map) {
    return ZeroTrustGatewaySettingsSettingsRegionsCertificate(
      id: pulumi.Input.fromValue(map['id'] as String),
    );
  }
}
