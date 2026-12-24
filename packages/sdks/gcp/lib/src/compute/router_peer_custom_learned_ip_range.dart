// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouterPeerCustomLearnedIpRange({
  /// The IP range to learn. The value must be a
  /// CIDR-formatted string.
  required final pulumi.Input<String> range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'range': range};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(range: pulumi.decodeInput(map['range'], pulumi.decodeString));
  }
}
