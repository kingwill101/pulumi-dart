// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceDeploymentConfigurationCanaryConfiguration({
  /// Time to wait before shifting remaining traffic
  required final pulumi.Input<String> canaryBakeTimeInMinutes,

  /// Percentage of traffic to route to canary deployment
  required final pulumi.Input<double> canaryPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canaryBakeTimeInMinutes': canaryBakeTimeInMinutes,
      'canaryPercent': canaryPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canaryBakeTimeInMinutes: pulumi.decodeInput(
        map['canaryBakeTimeInMinutes'],
        pulumi.decodeString,
      ),
      canaryPercent: pulumi.decodeInput(
        map['canaryPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
