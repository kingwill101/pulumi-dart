// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceDeploymentConfigurationLinearConfiguration({
  /// Time to wait between deployment steps
  required final pulumi.Input<String> stepBakeTimeInMinutes,

  /// Percentage of traffic to shift in each step
  required final pulumi.Input<double> stepPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stepBakeTimeInMinutes': stepBakeTimeInMinutes,
      'stepPercent': stepPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stepBakeTimeInMinutes: pulumi.decodeInput(
        map['stepBakeTimeInMinutes'],
        pulumi.decodeString,
      ),
      stepPercent: pulumi.decodeInput(map['stepPercent'], pulumi.decodeNumber),
    );
  }
}
