// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_identity_provider_saml_certificate_set_current_certificate.dart';

class const ZeroTrustAccessIdentityProviderSamlCertificateSet({
  /// Timestamp when the certificate set was created
  final pulumi.Input<String?>? createdAt,

  /// The currently active certificate used for encrypting SAML assertions
  final pulumi.Input<
    ZeroTrustAccessIdentityProviderSamlCertificateSetCurrentCertificate?
  >?
  currentCertificate,

  /// The previous certificate, maintained during rotation to ensure continuity. Null if no rotation has occurred. Mirrors the structure of `samlCertificate`.
  final pulumi.Input<String?>? previousCertificate,

  /// Unique identifier for the certificate set
  final pulumi.Input<String?>? uid,

  /// Timestamp when the certificate set was last updated (e.g., during rotation)
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'currentCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessIdentityProviderSamlCertificateSetCurrentCertificate,
            Map<String, dynamic>
          >(currentCertificate, (value) => value.toMap()),
      'previousCertificate': ?previousCertificate,
      'uid': ?uid,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      currentCertificate: pulumi.decodeOptionalObjectInput(
        map['currentCertificate'],
        ZeroTrustAccessIdentityProviderSamlCertificateSetCurrentCertificate
            .fromMap,
      ),
      previousCertificate: pulumi.decodeOptionalInput(
        map['previousCertificate'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
