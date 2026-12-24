// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SigningCertificate resources.
class const SigningCertificateState({
  /// The contents of the signing certificate in PEM-encoded format.
  final pulumi.Input<String?>? certificateBody,

  /// The ID for the signing certificate.
  final pulumi.Input<String?>? certificateId,

  /// The status you want to assign to the certificate. `Active` means that the certificate can be used for programmatic calls to Amazon Web Services `Inactive` means that the certificate cannot be used.
  final pulumi.Input<String?>? status,

  /// The name of the user the signing certificate is for.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateBody': ?certificateBody,
      'certificateId': ?certificateId,
      'status': ?status,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateBody: pulumi.decodeOptionalInput(
        map['certificateBody'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
