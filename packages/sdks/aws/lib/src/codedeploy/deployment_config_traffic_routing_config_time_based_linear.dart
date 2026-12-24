// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentConfigTrafficRoutingConfigTimeBasedLinear({
  /// The number of minutes between each incremental traffic shift of a `TimeBasedLinear` deployment.
  final pulumi.Input<int?>? interval,

  /// The percentage of traffic that is shifted at the start of each increment of a `TimeBasedLinear` deployment.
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
