// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A DSSE signature
class const EnvelopeSignatureResponseContaineranalysisV1alpha1({
  /// A reference id to the key being used for signing
  required final pulumi.Input<String> keyid,

  /// The signature itself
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
