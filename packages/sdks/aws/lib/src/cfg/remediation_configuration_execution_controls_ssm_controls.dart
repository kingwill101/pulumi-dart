// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RemediationConfigurationExecutionControlsSsmControls({
  /// Maximum percentage of remediation actions allowed to run in parallel on the non-compliant resources for that specific rule. The default value is 10%.
  final pulumi.Input<int?>? concurrentExecutionRatePercentage,

  /// Percentage of errors that are allowed before SSM stops running automations on non-compliant resources for that specific rule. The default is 50%.
  final pulumi.Input<int?>? errorPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrentExecutionRatePercentage': ?concurrentExecutionRatePercentage,
      'errorPercentage': ?errorPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrentExecutionRatePercentage: pulumi.decodeOptionalInput(
        map['concurrentExecutionRatePercentage'],
        pulumi.decodeInt,
      ),
      errorPercentage: pulumi.decodeOptionalInput(
        map['errorPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
