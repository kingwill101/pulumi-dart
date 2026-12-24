// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_iam_admin_v1_workforce_pool_provider_oidc_client_secret.dart';
import 'google_iam_admin_v1_workforce_pool_provider_oidc_web_sso_config.dart';

/// Represents an OpenId Connect 1.0 identity provider.
class const GoogleIamAdminV1WorkforcePoolProviderOidc({
  /// The client ID. Must match the audience claim of the JWT issued by the identity provider.
  required final pulumi.Input<String> clientId,

  /// The optional client secret. Required to enable Authorization Code flow for web sign-in.
  final pulumi.Input<GoogleIamAdminV1WorkforcePoolProviderOidcClientSecret?>?
  clientSecret,

  /// The OIDC issuer URI. Must be a valid URI using the 'https' scheme.
  required final pulumi.Input<String> issuerUri,

  /// OIDC JWKs in JSON String format. For details on the definition of a JWK, see https://tools.ietf.org/html/rfc7517. If not set, the `jwks_uri` from the discovery document(fetched from the .well-known path of the `issuer_uri`) will be used. Currently, RSA and EC asymmetric keys are supported. The JWK must use following format and include only the following fields: { "keys": [ { "kty": "RSA/EC", "alg": "", "use": "sig", "kid": "", "n": "", "e": "", "x": "", "y": "", "crv": "" } ] }
  final pulumi.Input<String?>? jwksJson,

  /// Configuration for web single sign-on for the OIDC provider. Here, web sign-in refers to console sign-in and gcloud sign-in through the browser.
  required final pulumi.Input<
    GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfig
  >
  webSsoConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleIamAdminV1WorkforcePoolProviderOidcClientSecret,
            Map<String, dynamic>
          >(clientSecret, (value) => value.toMap()),
      'issuerUri': issuerUri,
      'jwksJson': ?jwksJson,
      'webSsoConfig':
          pulumi.Input.mapInputValue<
            GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfig,
            Map<String, dynamic>
          >(webSsoConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalObjectInput(
        map['clientSecret'],
        GoogleIamAdminV1WorkforcePoolProviderOidcClientSecret.fromMap,
      ),
      issuerUri: pulumi.decodeInput(map['issuerUri'], pulumi.decodeString),
      jwksJson: pulumi.decodeOptionalInput(
        map['jwksJson'],
        pulumi.decodeString,
      ),
      webSsoConfig: pulumi.decodeObjectInput(
        map['webSsoConfig'],
        GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfig.fromMap,
      ),
    );
  }
}
