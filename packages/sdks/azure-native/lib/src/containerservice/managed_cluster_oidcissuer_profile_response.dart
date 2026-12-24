// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The OIDC issuer profile of the Managed Cluster.
class const ManagedClusterOIDCIssuerProfileResponse({
  /// Whether the OIDC issuer is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The OIDC issuer url of the Managed Cluster.
  required final pulumi.Input<String> issuerURL,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'issuerURL': issuerURL};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      issuerURL: pulumi.decodeInput(map['issuerURL'], pulumi.decodeString),
    );
  }
}
