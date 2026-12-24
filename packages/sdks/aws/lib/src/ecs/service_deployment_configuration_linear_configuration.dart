// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceDeploymentConfigurationLinearConfiguration({
  /// Number of minutes to wait between each step during a linear deployment. Valid range: 0-1440 minutes.
  final pulumi.Input<String?>? stepBakeTimeInMinutes,

  /// Percentage of traffic to shift in each step during a linear deployment. Valid range: 3.0-100.0.
  final pulumi.Input<double?>? stepPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stepBakeTimeInMinutes': ?stepBakeTimeInMinutes,
      'stepPercent': ?stepPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stepBakeTimeInMinutes: pulumi.decodeOptionalInput(
        map['stepBakeTimeInMinutes'],
        pulumi.decodeString,
      ),
      stepPercent: pulumi.decodeOptionalInput(
        map['stepPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
