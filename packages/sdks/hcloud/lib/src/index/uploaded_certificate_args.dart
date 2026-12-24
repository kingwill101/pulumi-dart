// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_uploaded_certificate_uploaded_certificate_args_doc}
/// The set of arguments for UploadedCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_uploaded_certificate_uploaded_certificate_args_doc}
class const UploadedCertificateArgs({
  /// PEM encoded TLS certificate.
  required final pulumi.Input<String> certificate,

  /// User-defined labels (key-value pairs) the
  /// certificate should be created with.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Certificate.
  final pulumi.Input<String?>? name,

  /// PEM encoded private key belonging to the certificate.
  required final pulumi.Input<String> privateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'labels': ?labels,
      'name': ?name,
      'privateKey': privateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
    );
  }
}
