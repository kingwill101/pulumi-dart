// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_identity_providers_result_saml_certificate_set_current_certificate.dart';

class const GetZeroTrustAccessIdentityProvidersResultSamlCertificateSet({
  /// Timestamp when the certificate set was created
  required final pulumi.Input<String> createdAt,

  /// The currently active certificate used for encrypting SAML assertions
  required final pulumi.Input<
    GetZeroTrustAccessIdentityProvidersResultSamlCertificateSetCurrentCertificate
  >
  currentCertificate,

  /// The previous certificate, maintained during rotation to ensure continuity. Null if no rotation has occurred. Mirrors the structure of `samlCertificate`.
  required final pulumi.Input<String> previousCertificate,

  /// Unique identifier for the certificate set
  required final pulumi.Input<String> uid,

  /// Timestamp when the certificate set was last updated (e.g., during rotation)
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'currentCertificate':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessIdentityProvidersResultSamlCertificateSetCurrentCertificate,
            Map<String, dynamic>
          >(currentCertificate, (value) => value.toMap()),
      'previousCertificate': previousCertificate,
      'uid': uid,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      currentCertificate: pulumi.decodeObjectInput(
        map['currentCertificate'],
        GetZeroTrustAccessIdentityProvidersResultSamlCertificateSetCurrentCertificate
            .fromMap,
      ),
      previousCertificate: pulumi.decodeInput(
        map['previousCertificate'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
