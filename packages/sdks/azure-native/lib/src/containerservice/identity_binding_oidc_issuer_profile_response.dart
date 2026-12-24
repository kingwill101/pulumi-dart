// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IdentityBinding OIDC issuer profile.
class const IdentityBindingOidcIssuerProfileResponse({
  /// The OIDC issuer URL of the IdentityBinding.
  required final pulumi.Input<String> oidcIssuerUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'oidcIssuerUrl': oidcIssuerUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oidcIssuerUrl: pulumi.decodeInput(
        map['oidcIssuerUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
