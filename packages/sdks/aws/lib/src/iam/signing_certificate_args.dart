// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_signing_certificate_signing_certificate_args_doc}
/// The set of arguments for SigningCertificate.
/// {@endtemplate}
/// {@macro pulumi_iam_signing_certificate_signing_certificate_args_doc}
class const SigningCertificateArgs({
  /// The contents of the signing certificate in PEM-encoded format.
  required final pulumi.Input<String> certificateBody,

  /// The status you want to assign to the certificate. `Active` means that the certificate can be used for programmatic calls to Amazon Web Services `Inactive` means that the certificate cannot be used.
  final pulumi.Input<String?>? status,

  /// The name of the user the signing certificate is for.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateBody': certificateBody,
      'status': ?status,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateBody: pulumi.decodeInput(
        map['certificateBody'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
