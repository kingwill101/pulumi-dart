// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationBlockPhysicalTopology({
  /// The hash of the capacity block within the cluster.
  required final pulumi.Input<String> block,

  /// The cluster name of the reservation block.
  required final pulumi.Input<String> cluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'block': block, 'cluster': cluster};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      block: pulumi.decodeInput(map['block'], pulumi.decodeString),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
    );
  }
}
