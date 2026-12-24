// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceDeploymentConfigurationCanaryConfiguration({
  /// Number of minutes to wait before shifting all traffic to the new deployment. Valid range: 0-1440 minutes.
  final pulumi.Input<String?>? canaryBakeTimeInMinutes,

  /// Percentage of traffic to route to the canary deployment. Valid range: 0.1-100.0.
  final pulumi.Input<double?>? canaryPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canaryBakeTimeInMinutes': ?canaryBakeTimeInMinutes,
      'canaryPercent': ?canaryPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canaryBakeTimeInMinutes: pulumi.decodeOptionalInput(
        map['canaryBakeTimeInMinutes'],
        pulumi.decodeString,
      ),
      canaryPercent: pulumi.decodeOptionalInput(
        map['canaryPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
