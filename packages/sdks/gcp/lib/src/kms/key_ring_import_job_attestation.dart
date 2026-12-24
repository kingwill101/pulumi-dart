// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyRingImportJobAttestation({
  /// (Output)
  /// The attestation data provided by the HSM when the key operation was performed.
  /// A base64-encoded string.
  final pulumi.Input<String?>? content,

  /// (Output)
  /// The format of the attestation data.
  final pulumi.Input<String?>? format,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content, 'format': ?format};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
    );
  }
}
