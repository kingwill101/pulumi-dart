// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOutboundWebIdentityFederation.
class const GetOutboundWebIdentityFederationResult({
  /// A unique issuer URL for your AWS account that hosts the OpenID Connect (OIDC) discovery endpoints.
  final String? issuerIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'issuerIdentifier': ?issuerIdentifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerIdentifier: pulumi.decodeOptional(
        map['issuerIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
