// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterServerlessv2ScalingConfiguration({
  /// Maximum capacity for an Aurora DB cluster in `provisioned` DB engine mode. The maximum capacity must be greater than or equal to the minimum capacity. Valid capacity values are in a range of `0` up to `256` in steps of `0.5`.
  required final pulumi.Input<double> maxCapacity,

  /// Minimum capacity for an Aurora DB cluster in `provisioned` DB engine mode. The minimum capacity must be lesser than or equal to the maximum capacity. Valid capacity values are in a range of `0` up to `256` in steps of `0.5`.
  required final pulumi.Input<double> minCapacity,

  /// Time, in seconds, before an Aurora DB cluster in `provisioned` DB engine mode is paused. Valid values are `300` through `86400`.
  final pulumi.Input<int?>? secondsUntilAutoPause,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': maxCapacity,
      'minCapacity': minCapacity,
      'secondsUntilAutoPause': ?secondsUntilAutoPause,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeInput(map['maxCapacity'], pulumi.decodeNumber),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeNumber),
      secondsUntilAutoPause: pulumi.decodeOptionalInput(
        map['secondsUntilAutoPause'],
        pulumi.decodeInt,
      ),
    );
  }
}
