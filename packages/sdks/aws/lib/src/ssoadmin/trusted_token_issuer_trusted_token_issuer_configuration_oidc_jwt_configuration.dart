// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrustedTokenIssuerTrustedTokenIssuerConfigurationOidcJwtConfiguration({
  /// Specifies the path of the source attribute in the JWT from the trusted token issuer.
  required final pulumi.Input<String> claimAttributePath,

  /// Specifies path of the destination attribute in a JWT from IAM Identity Center. The attribute mapped by this JMESPath expression is compared against the attribute mapped by `claimAttributePath` when a trusted token issuer token is exchanged for an IAM Identity Center token.
  required final pulumi.Input<String> identityStoreAttributePath,

  /// Specifies the URL that IAM Identity Center uses for OpenID Discovery. OpenID Discovery is used to obtain the information required to verify the tokens that the trusted token issuer generates.
  required final pulumi.Input<String> issuerUrl,

  /// The method that the trusted token issuer can use to retrieve the JSON Web Key Set used to verify a JWT. Valid values are `OPEN_ID_DISCOVERY`
  required final pulumi.Input<String> jwksRetrievalOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimAttributePath': claimAttributePath,
      'identityStoreAttributePath': identityStoreAttributePath,
      'issuerUrl': issuerUrl,
      'jwksRetrievalOption': jwksRetrievalOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimAttributePath: pulumi.decodeInput(
        map['claimAttributePath'],
        pulumi.decodeString,
      ),
      identityStoreAttributePath: pulumi.decodeInput(
        map['identityStoreAttributePath'],
        pulumi.decodeString,
      ),
      issuerUrl: pulumi.decodeInput(map['issuerUrl'], pulumi.decodeString),
      jwksRetrievalOption: pulumi.decodeInput(
        map['jwksRetrievalOption'],
        pulumi.decodeString,
      ),
    );
  }
}
