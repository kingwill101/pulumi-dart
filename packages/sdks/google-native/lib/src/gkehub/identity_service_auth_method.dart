// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_service_azure_adconfig.dart';
import 'identity_service_google_config.dart';
import 'identity_service_oidc_config.dart';

/// Configuration of an auth method for a member/cluster. Only one authentication method (e.g., OIDC and LDAP) can be set per AuthMethod.
class const IdentityServiceAuthMethod({
  /// AzureAD specific Configuration.
  final pulumi.Input<IdentityServiceAzureADConfig?>? azureadConfig,

  /// GoogleConfig specific configuration.
  final pulumi.Input<IdentityServiceGoogleConfig?>? googleConfig,

  /// Identifier for auth config.
  final pulumi.Input<String?>? name,

  /// OIDC specific configuration.
  final pulumi.Input<IdentityServiceOidcConfig?>? oidcConfig,

  /// Proxy server address to use for auth method.
  final pulumi.Input<String?>? proxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceAzureADConfig,
            Map<String, dynamic>
          >(azureadConfig, (value) => value.toMap()),
      'googleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceGoogleConfig,
            Map<String, dynamic>
          >(googleConfig, (value) => value.toMap()),
      'name': ?name,
      'oidcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceOidcConfig,
            Map<String, dynamic>
          >(oidcConfig, (value) => value.toMap()),
      'proxy': ?proxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureadConfig: pulumi.decodeOptionalObjectInput(
        map['azureadConfig'],
        IdentityServiceAzureADConfig.fromMap,
      ),
      googleConfig: pulumi.decodeOptionalObjectInput(
        map['googleConfig'],
        IdentityServiceGoogleConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oidcConfig: pulumi.decodeOptionalObjectInput(
        map['oidcConfig'],
        IdentityServiceOidcConfig.fromMap,
      ),
      proxy: pulumi.decodeOptionalInput(map['proxy'], pulumi.decodeString),
    );
  }
}
