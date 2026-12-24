// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the certificate.
class const CertificateResponse({
  /// Certificate created date.
  final pulumi.Input<String?>? createdDate,

  /// The timestamp when the revocation is effective.
  final pulumi.Input<String?>? effectiveAt,

  /// Enhanced key usage of the certificate.
  final pulumi.Input<String?>? enhancedKeyUsage,

  /// Certificate expiry date.
  final pulumi.Input<String?>? expiryDate,

  /// Reason for the revocation failure.
  final pulumi.Input<String?>? failureReason,

  /// Reason for revocation.
  final pulumi.Input<String?>? reason,

  /// Remarks for the revocation.
  final pulumi.Input<String?>? remarks,

  /// The timestamp when the revocation is requested.
  final pulumi.Input<String?>? requestedAt,

  /// Serial number of the certificate.
  final pulumi.Input<String?>? serialNumber,

  /// Status of the certificate.
  required final pulumi.Input<String> status,

  /// Subject name of the certificate.
  final pulumi.Input<String?>? subjectName,

  /// Thumbprint of the certificate.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': ?createdDate,
      'effectiveAt': ?effectiveAt,
      'enhancedKeyUsage': ?enhancedKeyUsage,
      'expiryDate': ?expiryDate,
      'failureReason': ?failureReason,
      'reason': ?reason,
      'remarks': ?remarks,
      'requestedAt': ?requestedAt,
      'serialNumber': ?serialNumber,
      'status': status,
      'subjectName': ?subjectName,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      effectiveAt: pulumi.decodeOptionalInput(
        map['effectiveAt'],
        pulumi.decodeString,
      ),
      enhancedKeyUsage: pulumi.decodeOptionalInput(
        map['enhancedKeyUsage'],
        pulumi.decodeString,
      ),
      expiryDate: pulumi.decodeOptionalInput(
        map['expiryDate'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      remarks: pulumi.decodeOptionalInput(map['remarks'], pulumi.decodeString),
      requestedAt: pulumi.decodeOptionalInput(
        map['requestedAt'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      subjectName: pulumi.decodeOptionalInput(
        map['subjectName'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
