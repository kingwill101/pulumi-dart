// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listOpenIdConnectProviderSecrets.
class const ListOpenIdConnectProviderSecretsResult({
  /// Client or app secret used in IdentityProviders, Aad, OpenID or OAuth.
  final String? clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientSecret': ?clientSecret};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
