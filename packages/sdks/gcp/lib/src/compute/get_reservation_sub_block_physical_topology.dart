// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationSubBlockPhysicalTopology({
  /// The hash of the capacity block within the cluster.
  required final pulumi.Input<String> block,

  /// The cluster name of the reservation sub-block.
  required final pulumi.Input<String> cluster,

  /// The hash of the capacity sub-block within the capacity block.
  required final pulumi.Input<String> subBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'block': block,
      'cluster': cluster,
      'subBlock': subBlock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      block: pulumi.decodeInput(map['block'], pulumi.decodeString),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      subBlock: pulumi.decodeInput(map['subBlock'], pulumi.decodeString),
    );
  }
}
