// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateResponse({
  /// PEM formatted public key.
  final pulumi.Input<String?>? pem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pem': ?pem};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pem: pulumi.decodeOptionalInput(map['pem'], pulumi.decodeString),
    );
  }
}
