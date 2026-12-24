// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterCapacityConfiguration({
  /// Number of instances running in a cluster. Must be at least 1 and at most 5.
  required final pulumi.Input<int> nodeCount,

  /// Hardware of the host computer used for your cluster instance. Valid values are `kx.s.large`, `kx.s.xlarge`, `kx.s.2xlarge`, `kx.s.4xlarge`, `kx.s.8xlarge`, `kx.s.16xlarge`, and `kx.s.32xlarge`.
  required final pulumi.Input<String> nodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeCount': nodeCount, 'nodeType': nodeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
    );
  }
}
