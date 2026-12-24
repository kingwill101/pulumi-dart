// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_mtls_certificate_get_mtls_certificate_args_doc}
/// Arguments for getMtlsCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_mtls_certificate_get_mtls_certificate_args_doc}
class const GetMtlsCertificateArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Identifier.
  required final pulumi.Input<String> mtlsCertificateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'mtlsCertificateId': mtlsCertificateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      mtlsCertificateId: pulumi.decodeInput(
        map['mtlsCertificateId'],
        pulumi.decodeString,
      ),
    );
  }
}
