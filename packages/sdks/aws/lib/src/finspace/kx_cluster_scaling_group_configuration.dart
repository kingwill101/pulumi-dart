// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterScalingGroupConfiguration({
  /// Number of vCPUs that you want to reserve for each node of this kdb cluster on the scaling group host.
  final pulumi.Input<double?>? cpu,

  /// Hard limit on the amount of memory a kdb cluster can use.
  final pulumi.Input<int?>? memoryLimit,

  /// Reservation of the minimum amount of memory that should be available on the scaling group for a kdb cluster to be successfully placed in a scaling group.
  required final pulumi.Input<int> memoryReservation,

  /// Number of kdb cluster nodes.
  required final pulumi.Input<int> nodeCount,

  /// Unique identifier for the kdb scaling group.
  required final pulumi.Input<String> scalingGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': ?cpu,
      'memoryLimit': ?memoryLimit,
      'memoryReservation': memoryReservation,
      'nodeCount': nodeCount,
      'scalingGroupName': scalingGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      memoryLimit: pulumi.decodeOptionalInput(
        map['memoryLimit'],
        pulumi.decodeInt,
      ),
      memoryReservation: pulumi.decodeInput(
        map['memoryReservation'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      scalingGroupName: pulumi.decodeInput(
        map['scalingGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
