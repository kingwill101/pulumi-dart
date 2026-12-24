// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The OIDC issuer details for JWTAuthenticator.
class const JWTAuthenticatorIssuerResponse({
  /// The set of acceptable audiences the JWT must be issued to. At least one is required. When multiple is set, AudienceMatchPolicy is used in API Server configuration.
  required final pulumi.Input<List<String>> audiences,

  /// The issuer URL. The URL must begin with the scheme https and cannot contain a query string or fragment. This must match the "iss" claim in the presented JWT, and the issuer returned from discovery.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audiences': audiences, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audiences: pulumi.decodeInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
