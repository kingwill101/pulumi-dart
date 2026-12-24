// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of CertificateDetails
class const CertificateDetailsResponse({
  /// The CA identifier of the CA certificate used for the DB instance's server certificate.
  final pulumi.Input<String?>? caIdentifier,

  /// The expiration date of the DB instance’s server certificate.
  final pulumi.Input<String?>? validTill,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caIdentifier': ?caIdentifier,
      'validTill': ?validTill,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caIdentifier: pulumi.decodeOptionalInput(
        map['caIdentifier'],
        pulumi.decodeString,
      ),
      validTill: pulumi.decodeOptionalInput(
        map['validTill'],
        pulumi.decodeString,
      ),
    );
  }
}
