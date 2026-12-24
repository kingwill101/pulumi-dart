// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_service_azure_adconfig_response_gkehub_v1alpha.dart';
import 'identity_service_google_config_response_gkehub_v1alpha.dart';
import 'identity_service_oidc_config_response_gkehub_v1alpha.dart';

/// Configuration of an auth method for a member/cluster. Only one authentication method (e.g., OIDC and LDAP) can be set per AuthMethod.
class const IdentityServiceAuthMethodResponseGkehubV1alpha({
  /// AzureAD specific Configuration.
  required final pulumi.Input<IdentityServiceAzureADConfigResponseGkehubV1alpha>
  azureadConfig,

  /// GoogleConfig specific configuration.
  required final pulumi.Input<IdentityServiceGoogleConfigResponseGkehubV1alpha>
  googleConfig,

  /// Identifier for auth config.
  required final pulumi.Input<String> name,

  /// OIDC specific configuration.
  required final pulumi.Input<IdentityServiceOidcConfigResponseGkehubV1alpha>
  oidcConfig,

  /// Proxy server address to use for auth method.
  required final pulumi.Input<String> proxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadConfig':
          pulumi.Input.mapInputValue<
            IdentityServiceAzureADConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(azureadConfig, (value) => value.toMap()),
      'googleConfig':
          pulumi.Input.mapInputValue<
            IdentityServiceGoogleConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(googleConfig, (value) => value.toMap()),
      'name': name,
      'oidcConfig':
          pulumi.Input.mapInputValue<
            IdentityServiceOidcConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(oidcConfig, (value) => value.toMap()),
      'proxy': proxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureadConfig: pulumi.decodeObjectInput(
        map['azureadConfig'],
        IdentityServiceAzureADConfigResponseGkehubV1alpha.fromMap,
      ),
      googleConfig: pulumi.decodeObjectInput(
        map['googleConfig'],
        IdentityServiceGoogleConfigResponseGkehubV1alpha.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      oidcConfig: pulumi.decodeObjectInput(
        map['oidcConfig'],
        IdentityServiceOidcConfigResponseGkehubV1alpha.fromMap,
      ),
      proxy: pulumi.decodeInput(map['proxy'], pulumi.decodeString),
    );
  }
}
