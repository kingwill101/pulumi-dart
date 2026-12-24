// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_identity_providers_result_config.dart';
import 'get_zero_trust_access_identity_providers_result_saml_certificate_set.dart';
import 'get_zero_trust_access_identity_providers_result_scim_config.dart';

class const GetZeroTrustAccessIdentityProvidersResult({
  /// The configuration parameters for the identity provider. To view the required parameters for a specific provider, refer to our [developer documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
  required final pulumi.Input<GetZeroTrustAccessIdentityProvidersResultConfig>
  config,

  /// UUID.
  required final pulumi.Input<String> id,

  /// The name of the identity provider, shown to users on the login page.
  required final pulumi.Input<String> name,

  /// Indicates that the identity provider is immutable and cannot be updated or deleted via the API.
  required final pulumi.Input<bool> readOnly,

  /// The SAML encryption certificate set details, including current and previous certificates.
  /// Only present for SAML identity providers with a certificate set assigned.
  required final pulumi.Input<
    GetZeroTrustAccessIdentityProvidersResultSamlCertificateSet
  >
  samlCertificateSet,

  /// The UID of the SAML encryption certificate set assigned to this Identity Provider.
  /// Only present for SAML identity providers with encryption configured.
  /// Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`.
  required final pulumi.Input<String> samlCertificateSetId,

  /// The configuration settings for enabling a System for Cross-Domain Identity Management (SCIM) with the identity provider.
  required final pulumi.Input<
    GetZeroTrustAccessIdentityProvidersResultScimConfig
  >
  scimConfig,

  /// The type of identity provider. To determine the value for a specific provider, refer to our [developer documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
  /// Available values: "onetimepin", "azureAD", "saml", "centrify", "facebook", "github", "google-apps", "google", "linkedin", "oidc", "duo", "okta", "onelogin", "pingone", "yandex", "cloudflare", "passkeys".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessIdentityProvidersResultConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'id': id,
      'name': name,
      'readOnly': readOnly,
      'samlCertificateSet':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessIdentityProvidersResultSamlCertificateSet,
            Map<String, dynamic>
          >(samlCertificateSet, (value) => value.toMap()),
      'samlCertificateSetId': samlCertificateSetId,
      'scimConfig':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessIdentityProvidersResultScimConfig,
            Map<String, dynamic>
          >(scimConfig, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GetZeroTrustAccessIdentityProvidersResultConfig.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
      samlCertificateSet: pulumi.decodeObjectInput(
        map['samlCertificateSet'],
        GetZeroTrustAccessIdentityProvidersResultSamlCertificateSet.fromMap,
      ),
      samlCertificateSetId: pulumi.decodeInput(
        map['samlCertificateSetId'],
        pulumi.decodeString,
      ),
      scimConfig: pulumi.decodeObjectInput(
        map['scimConfig'],
        GetZeroTrustAccessIdentityProvidersResultScimConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
