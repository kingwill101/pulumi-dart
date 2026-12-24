// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CertificateTemplate (v3 Extension in X.509).
class const CertificateTemplateResponse({
  /// The Major version of the template. Example: 100.
  required final pulumi.Input<int> majorVersion,

  /// The minor version of the template. Example: 12.
  required final pulumi.Input<int> minorVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'majorVersion': majorVersion,
      'minorVersion': minorVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      majorVersion: pulumi.decodeInput(map['majorVersion'], pulumi.decodeInt),
      minorVersion: pulumi.decodeInput(map['minorVersion'], pulumi.decodeInt),
    );
  }
}
