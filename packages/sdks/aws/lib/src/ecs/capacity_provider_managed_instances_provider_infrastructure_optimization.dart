// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityProviderManagedInstancesProviderInfrastructureOptimization({
  /// Number of seconds Amazon ECS Managed Instances waits before optimizing EC2 instances that have become idle or underutilized. A longer delay increases the likelihood of placing new tasks on idle instances, reducing startup time. A shorter delay helps reduce infrastructure costs by optimizing idle instances more quickly. Valid values are `-1` to disable automatic infrastructure optimization, `0` to `3600` (inclusive) to specify the number of seconds to wait before optimizing instances, or leave unset (null) to use the default optimization behavior.
  final pulumi.Input<int?>? scaleInAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scaleInAfter': ?scaleInAfter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleInAfter: pulumi.decodeOptionalInput(
        map['scaleInAfter'],
        pulumi.decodeInt,
      ),
    );
  }
}
