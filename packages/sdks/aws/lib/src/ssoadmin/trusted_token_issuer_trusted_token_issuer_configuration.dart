// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trusted_token_issuer_trusted_token_issuer_configuration_oidc_jwt_configuration.dart';

class const TrustedTokenIssuerTrustedTokenIssuerConfiguration({
  /// A block that describes the settings for a trusted token issuer that works with OpenID Connect (OIDC) by using JSON Web Tokens (JWT). See Documented below below.
  required final pulumi.Input<
    TrustedTokenIssuerTrustedTokenIssuerConfigurationOidcJwtConfiguration
  >
  oidcJwtConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oidcJwtConfiguration':
          pulumi.Input.mapInputValue<
            TrustedTokenIssuerTrustedTokenIssuerConfigurationOidcJwtConfiguration,
            Map<String, dynamic>
          >(oidcJwtConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oidcJwtConfiguration: pulumi.decodeObjectInput(
        map['oidcJwtConfiguration'],
        TrustedTokenIssuerTrustedTokenIssuerConfigurationOidcJwtConfiguration
            .fromMap,
      ),
    );
  }
}
