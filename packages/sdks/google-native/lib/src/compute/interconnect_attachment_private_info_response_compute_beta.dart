// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information for an interconnect attachment when this belongs to an interconnect of type DEDICATED.
class const InterconnectAttachmentPrivateInfoResponseComputeBeta({
  /// 802.1q encapsulation tag to be used for traffic between Google and the customer, going to and from this network and region.
  required final pulumi.Input<int> tag8021q,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tag8021q': tag8021q};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tag8021q: pulumi.decodeInput(map['tag8021q'], pulumi.decodeInt),
    );
  }
}
