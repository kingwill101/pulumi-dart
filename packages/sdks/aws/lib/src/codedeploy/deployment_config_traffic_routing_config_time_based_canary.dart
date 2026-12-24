// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentConfigTrafficRoutingConfigTimeBasedCanary({
  /// The number of minutes between the first and second traffic shifts of a `TimeBasedCanary` deployment.
  final pulumi.Input<int?>? interval,

  /// The percentage of traffic to shift in the first increment of a `TimeBasedCanary` deployment.
  final pulumi.Input<int?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interval': ?interval, 'percentage': ?percentage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
