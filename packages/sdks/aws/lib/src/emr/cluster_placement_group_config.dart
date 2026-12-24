// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterPlacementGroupConfig({
  /// Role of the instance in the cluster. Valid Values: `MASTER`, `CORE`, `TASK`.
  required final pulumi.Input<String> instanceRole,

  /// EC2 Placement Group strategy associated with instance role. Valid Values: `SPREAD`, `PARTITION`, `CLUSTER`, `NONE`.
  final pulumi.Input<String?>? placementStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceRole': instanceRole,
      'placementStrategy': ?placementStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceRole: pulumi.decodeInput(
        map['instanceRole'],
        pulumi.decodeString,
      ),
      placementStrategy: pulumi.decodeOptionalInput(
        map['placementStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
