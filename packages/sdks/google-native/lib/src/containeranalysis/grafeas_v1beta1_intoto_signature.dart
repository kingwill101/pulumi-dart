// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A signature object consists of the KeyID used and the signature itself.
class const GrafeasV1beta1IntotoSignature({
  final pulumi.Input<String?>? keyid,
  final pulumi.Input<String?>? sig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyid': ?keyid, 'sig': ?sig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyid: pulumi.decodeOptionalInput(map['keyid'], pulumi.decodeString),
      sig: pulumi.decodeOptionalInput(map['sig'], pulumi.decodeString),
    );
  }
}
