// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvelopeSignatureContaineranalysisV1beta1({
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
