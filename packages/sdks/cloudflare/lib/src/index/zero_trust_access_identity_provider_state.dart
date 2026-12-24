// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_identity_provider_config.dart';
import 'zero_trust_access_identity_provider_saml_certificate_set.dart';
import 'zero_trust_access_identity_provider_scim_config.dart';

/// Input properties used for looking up and filtering ZeroTrustAccessIdentityProvider resources.
class const ZeroTrustAccessIdentityProviderState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The configuration parameters for the identity provider. To view the required parameters for a specific provider, refer to our [developer documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
  final pulumi.Input<ZeroTrustAccessIdentityProviderConfig?>? config,

  /// The name of the identity provider, shown to users on the login page.
  final pulumi.Input<String?>? name,

  /// Indicates that the identity provider is immutable and cannot be updated or deleted via the API.
  final pulumi.Input<bool?>? readOnly,

  /// The SAML encryption certificate set details, including current and previous certificates.
  /// Only present for SAML identity providers with a certificate set assigned.
  final pulumi.Input<ZeroTrustAccessIdentityProviderSamlCertificateSet?>?
  samlCertificateSet,

  /// The UID of the SAML encryption certificate set assigned to this Identity Provider.
  /// Only present for SAML identity providers with encryption configured.
  /// Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`.
  final pulumi.Input<String?>? samlCertificateSetId,

  /// The configuration settings for enabling a System for Cross-Domain Identity Management (SCIM) with the identity provider.
  final pulumi.Input<ZeroTrustAccessIdentityProviderScimConfig?>? scimConfig,

  /// The type of identity provider. To determine the value for a specific provider, refer to our [developer documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
  /// Available values: "onetimepin", "azureAD", "saml", "centrify", "facebook", "github", "google-apps", "google", "linkedin", "oidc", "duo", "okta", "onelogin", "pingone", "yandex", "cloudflare", "passkeys".
  final pulumi.Input<String?>? type,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessIdentityProviderConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'name': ?name,
      'readOnly': ?readOnly,
      'samlCertificateSet':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessIdentityProviderSamlCertificateSet,
            Map<String, dynamic>
          >(samlCertificateSet, (value) => value.toMap()),
      'samlCertificateSetId': ?samlCertificateSetId,
      'scimConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessIdentityProviderScimConfig,
            Map<String, dynamic>
          >(scimConfig, (value) => value.toMap()),
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ZeroTrustAccessIdentityProviderConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      samlCertificateSet: pulumi.decodeOptionalObjectInput(
        map['samlCertificateSet'],
        ZeroTrustAccessIdentityProviderSamlCertificateSet.fromMap,
      ),
      samlCertificateSetId: pulumi.decodeOptionalInput(
        map['samlCertificateSetId'],
        pulumi.decodeString,
      ),
      scimConfig: pulumi.decodeOptionalObjectInput(
        map['scimConfig'],
        ZeroTrustAccessIdentityProviderScimConfig.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
