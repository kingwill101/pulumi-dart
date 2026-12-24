// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Node specific properties.
class const NodeInfoResponseRedisV1beta1({
  /// Location of the node.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(zone: pulumi.decodeInput(map['zone'], pulumi.decodeString));
  }
}
