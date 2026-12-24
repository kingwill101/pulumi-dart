// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an intermediate CA.
class const IntermediateCA({
  /// PEM intermediate certificate used for building up paths for validation. Each certificate provided in PEM format may occupy up to 5kB.
  final pulumi.Input<String?>? pemCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pemCertificate': ?pemCertificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pemCertificate: pulumi.decodeOptionalInput(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
