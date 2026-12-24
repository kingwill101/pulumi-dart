// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_identity_provider_config.dart';
import 'get_zero_trust_access_identity_provider_filter.dart';
import 'get_zero_trust_access_identity_provider_saml_certificate_set.dart';
import 'get_zero_trust_access_identity_provider_scim_config.dart';

/// Result data returned by getZeroTrustAccessIdentityProvider.
class const GetZeroTrustAccessIdentityProviderResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// The configuration parameters for the identity provider. To view the required parameters for a specific provider, refer to our [developer documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
  final GetZeroTrustAccessIdentityProviderConfig? config,
  final GetZeroTrustAccessIdentityProviderFilter? filter,

  /// UUID.
  final String? id,

  /// UUID.
  final String? identityProviderId,

  /// The name of the identity provider, shown to users on the login page.
  final String? name,

  /// Indicates that the identity provider is immutable and cannot be updated or deleted via the API.
  final bool? readOnly,

  /// The SAML encryption certificate set details, including current and previous certificates.
  /// Only present for SAML identity providers with a certificate set assigned.
  final GetZeroTrustAccessIdentityProviderSamlCertificateSet?
  samlCertificateSet,

  /// The UID of the SAML encryption certificate set assigned to this Identity Provider.
  /// Only present for SAML identity providers with encryption configured.
  /// Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`.
  final String? samlCertificateSetId,

  /// The configuration settings for enabling a System for Cross-Domain Identity Management (SCIM) with the identity provider.
  final GetZeroTrustAccessIdentityProviderScimConfig? scimConfig,

  /// The type of identity provider. To determine the value for a specific provider, refer to our [developer documentation](https://developers.cloudflare.com/cloudflare-one/identity/idp-integration/).
  /// Available values: "onetimepin", "azureAD", "saml", "centrify", "facebook", "github", "google-apps", "google", "linkedin", "oidc", "duo", "okta", "onelogin", "pingone", "yandex", "cloudflare", "passkeys".
  final String? type,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config': ?config?.toMap(),
      'filter': ?filter?.toMap(),
      'id': ?id,
      'identityProviderId': ?identityProviderId,
      'name': ?name,
      'readOnly': ?readOnly,
      'samlCertificateSet': ?samlCertificateSet?.toMap(),
      'samlCertificateSetId': ?samlCertificateSetId,
      'scimConfig': ?scimConfig?.toMap(),
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeNullableObject(
        map['config'],
        GetZeroTrustAccessIdentityProviderConfig.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustAccessIdentityProviderFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityProviderId: pulumi.decodeOptional(
        map['identityProviderId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeOptional(map['readOnly'], pulumi.decodeBool),
      samlCertificateSet: pulumi.decodeNullableObject(
        map['samlCertificateSet'],
        GetZeroTrustAccessIdentityProviderSamlCertificateSet.fromMap,
      ),
      samlCertificateSetId: pulumi.decodeOptional(
        map['samlCertificateSetId'],
        pulumi.decodeString,
      ),
      scimConfig: pulumi.decodeNullableObject(
        map['scimConfig'],
        GetZeroTrustAccessIdentityProviderScimConfig.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
