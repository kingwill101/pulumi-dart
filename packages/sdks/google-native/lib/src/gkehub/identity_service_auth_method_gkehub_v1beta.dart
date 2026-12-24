// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_service_azure_adconfig_gkehub_v1beta.dart';
import 'identity_service_google_config_gkehub_v1beta.dart';
import 'identity_service_oidc_config_gkehub_v1beta.dart';

/// Configuration of an auth method for a member/cluster. Only one authentication method (e.g., OIDC and LDAP) can be set per AuthMethod.
class const IdentityServiceAuthMethodGkehubV1beta({
  /// AzureAD specific Configuration.
  final pulumi.Input<IdentityServiceAzureADConfigGkehubV1beta?>? azureadConfig,

  /// GoogleConfig specific configuration.
  final pulumi.Input<IdentityServiceGoogleConfigGkehubV1beta?>? googleConfig,

  /// Identifier for auth config.
  final pulumi.Input<String?>? name,

  /// OIDC specific configuration.
  final pulumi.Input<IdentityServiceOidcConfigGkehubV1beta?>? oidcConfig,

  /// Proxy server address to use for auth method.
  final pulumi.Input<String?>? proxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceAzureADConfigGkehubV1beta,
            Map<String, dynamic>
          >(azureadConfig, (value) => value.toMap()),
      'googleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceGoogleConfigGkehubV1beta,
            Map<String, dynamic>
          >(googleConfig, (value) => value.toMap()),
      'name': ?name,
      'oidcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceOidcConfigGkehubV1beta,
            Map<String, dynamic>
          >(oidcConfig, (value) => value.toMap()),
      'proxy': ?proxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureadConfig: pulumi.decodeOptionalObjectInput(
        map['azureadConfig'],
        IdentityServiceAzureADConfigGkehubV1beta.fromMap,
      ),
      googleConfig: pulumi.decodeOptionalObjectInput(
        map['googleConfig'],
        IdentityServiceGoogleConfigGkehubV1beta.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oidcConfig: pulumi.decodeOptionalObjectInput(
        map['oidcConfig'],
        IdentityServiceOidcConfigGkehubV1beta.fromMap,
      ),
      proxy: pulumi.decodeOptionalInput(map['proxy'], pulumi.decodeString),
    );
  }
}
