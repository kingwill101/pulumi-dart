// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionAutomaticScalingCpuUtilization({
  /// Period of time over which CPU utilization is calculated.
  final pulumi.Input<String?>? aggregationWindowLength,

  /// Target CPU utilization ratio to maintain when scaling. Must be between 0 and 1.
  required final pulumi.Input<double> targetUtilization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationWindowLength': ?aggregationWindowLength,
      'targetUtilization': targetUtilization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationWindowLength: pulumi.decodeOptionalInput(
        map['aggregationWindowLength'],
        pulumi.decodeString,
      ),
      targetUtilization: pulumi.decodeInput(
        map['targetUtilization'],
        pulumi.decodeNumber,
      ),
    );
  }
}
