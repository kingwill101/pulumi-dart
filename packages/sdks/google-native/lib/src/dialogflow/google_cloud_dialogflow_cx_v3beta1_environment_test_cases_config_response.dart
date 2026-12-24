// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration for continuous tests.
class const GoogleCloudDialogflowCxV3beta1EnvironmentTestCasesConfigResponse({
  /// Whether to run test cases in TestCasesConfig.test_cases periodically. Default false. If set to true, run once a day.
  required final pulumi.Input<bool> enableContinuousRun,

  /// Whether to run test cases in TestCasesConfig.test_cases before deploying a flow version to the environment. Default false.
  required final pulumi.Input<bool> enablePredeploymentRun,

  /// A list of test case names to run. They should be under the same agent. Format of each test case name: `projects//locations/ /agents//testCases/`
  required final pulumi.Input<List<String>> testCases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableContinuousRun': enableContinuousRun,
      'enablePredeploymentRun': enablePredeploymentRun,
      'testCases': testCases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableContinuousRun: pulumi.decodeInput(
        map['enableContinuousRun'],
        pulumi.decodeBool,
      ),
      enablePredeploymentRun: pulumi.decodeInput(
        map['enablePredeploymentRun'],
        pulumi.decodeBool,
      ),
      testCases: pulumi.decodeInput(
        map['testCases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
