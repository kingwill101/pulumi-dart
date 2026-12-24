// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyRingImportJobPublicKey({
  /// (Output)
  /// The public key, encoded in PEM format. For more information, see the RFC 7468 sections
  /// for General Considerations and Textual Encoding of Subject Public Key Info.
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
