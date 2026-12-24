// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_service_azure_adconfig_response.dart';
import 'identity_service_google_config_response.dart';
import 'identity_service_oidc_config_response.dart';

/// Configuration of an auth method for a member/cluster. Only one authentication method (e.g., OIDC and LDAP) can be set per AuthMethod.
class const IdentityServiceAuthMethodResponse({
  /// AzureAD specific Configuration.
  required final pulumi.Input<IdentityServiceAzureADConfigResponse>
  azureadConfig,

  /// GoogleConfig specific configuration.
  required final pulumi.Input<IdentityServiceGoogleConfigResponse> googleConfig,

  /// Identifier for auth config.
  required final pulumi.Input<String> name,

  /// OIDC specific configuration.
  required final pulumi.Input<IdentityServiceOidcConfigResponse> oidcConfig,

  /// Proxy server address to use for auth method.
  required final pulumi.Input<String> proxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadConfig':
          pulumi.Input.mapInputValue<
            IdentityServiceAzureADConfigResponse,
            Map<String, dynamic>
          >(azureadConfig, (value) => value.toMap()),
      'googleConfig':
          pulumi.Input.mapInputValue<
            IdentityServiceGoogleConfigResponse,
            Map<String, dynamic>
          >(googleConfig, (value) => value.toMap()),
      'name': name,
      'oidcConfig':
          pulumi.Input.mapInputValue<
            IdentityServiceOidcConfigResponse,
            Map<String, dynamic>
          >(oidcConfig, (value) => value.toMap()),
      'proxy': proxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureadConfig: pulumi.decodeObjectInput(
        map['azureadConfig'],
        IdentityServiceAzureADConfigResponse.fromMap,
      ),
      googleConfig: pulumi.decodeObjectInput(
        map['googleConfig'],
        IdentityServiceGoogleConfigResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      oidcConfig: pulumi.decodeObjectInput(
        map['oidcConfig'],
        IdentityServiceOidcConfigResponse.fromMap,
      ),
      proxy: pulumi.decodeInput(map['proxy'], pulumi.decodeString),
    );
  }
}
