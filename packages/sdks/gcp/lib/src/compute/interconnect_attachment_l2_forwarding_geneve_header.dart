// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectAttachmentL2ForwardingGeneveHeader({
  /// VNI is a 24-bit unique virtual network identifier.
  final pulumi.Input<int?>? vni,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vni': ?vni};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(vni: pulumi.decodeOptionalInput(map['vni'], pulumi.decodeInt));
  }
}
