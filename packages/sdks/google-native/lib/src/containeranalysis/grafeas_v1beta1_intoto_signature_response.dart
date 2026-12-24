// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A signature object consists of the KeyID used and the signature itself.
class const GrafeasV1beta1IntotoSignatureResponse({
  required final pulumi.Input<String> keyid,
  required final pulumi.Input<String> sig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyid': keyid, 'sig': sig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyid: pulumi.decodeInput(map['keyid'], pulumi.decodeString),
      sig: pulumi.decodeInput(map['sig'], pulumi.decodeString),
    );
  }
}
