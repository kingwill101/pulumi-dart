// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_template_response.dart';

/// Stores information about a certificate.
class const CertificateAttributesResponse({
  /// The X.509 extension for CertificateTemplate.
  required final pulumi.Input<CertificateTemplateResponse> certificateTemplate,

  /// The encoded certificate fingerprint.
  required final pulumi.Input<String> fingerprint,

  /// The name of the issuer of this certificate.
  required final pulumi.Input<String> issuer,

  /// Serial number of the certificate, Example: "123456789".
  required final pulumi.Input<String> serialNumber,

  /// The subject name of this certificate.
  required final pulumi.Input<String> subject,

  /// The certificate thumbprint.
  required final pulumi.Input<String> thumbprint,

  /// Validation state of this certificate.
  required final pulumi.Input<String> validationState,

  /// Certificate not valid at or after this timestamp.
  required final pulumi.Input<String> validityExpirationTime,

  /// Certificate not valid before this timestamp.
  required final pulumi.Input<String> validityStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateTemplate':
          pulumi.Input.mapInputValue<
            CertificateTemplateResponse,
            Map<String, dynamic>
          >(certificateTemplate, (value) => value.toMap()),
      'fingerprint': fingerprint,
      'issuer': issuer,
      'serialNumber': serialNumber,
      'subject': subject,
      'thumbprint': thumbprint,
      'validationState': validationState,
      'validityExpirationTime': validityExpirationTime,
      'validityStartTime': validityStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateTemplate: pulumi.decodeObjectInput(
        map['certificateTemplate'],
        CertificateTemplateResponse.fromMap,
      ),
      fingerprint: pulumi.decodeInput(map['fingerprint'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      validationState: pulumi.decodeInput(
        map['validationState'],
        pulumi.decodeString,
      ),
      validityExpirationTime: pulumi.decodeInput(
        map['validityExpirationTime'],
        pulumi.decodeString,
      ),
      validityStartTime: pulumi.decodeInput(
        map['validityStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
