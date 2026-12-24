// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Digest information.
class const DigestResponseContaineranalysisV1alpha1({
  /// `SHA1`, `SHA512` etc.
  required final pulumi.Input<String> algo,

  /// Value of the digest.
  required final pulumi.Input<String> digestBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'algo': algo, 'digestBytes': digestBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algo: pulumi.decodeInput(map['algo'], pulumi.decodeString),
      digestBytes: pulumi.decodeInput(map['digestBytes'], pulumi.decodeString),
    );
  }
}
