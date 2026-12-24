// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Digest information.
class const DigestContaineranalysisV1alpha1({
  /// `SHA1`, `SHA512` etc.
  final pulumi.Input<String?>? algo,

  /// Value of the digest.
  final pulumi.Input<String?>? digestBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'algo': ?algo, 'digestBytes': ?digestBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algo: pulumi.decodeOptionalInput(map['algo'], pulumi.decodeString),
      digestBytes: pulumi.decodeOptionalInput(
        map['digestBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
