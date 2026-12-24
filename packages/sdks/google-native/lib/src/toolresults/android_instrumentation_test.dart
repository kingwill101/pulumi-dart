// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A test of an Android application that can control an Android component independently of its normal lifecycle. See for more information on types of Android tests.
class const AndroidInstrumentationTest({
  /// The java package for the test to be executed. Required
  final pulumi.Input<String?>? testPackageId,

  /// The InstrumentationTestRunner class. Required
  final pulumi.Input<String?>? testRunnerClass,

  /// Each target must be fully qualified with the package name or class name, in one of these formats: - "package package_name" - "class package_name.class_name" - "class package_name.class_name#method_name" If empty, all targets in the module will be run.
  final pulumi.Input<List<String>?>? testTargets,

  /// The flag indicates whether Android Test Orchestrator will be used to run test or not.
  final pulumi.Input<bool?>? useOrchestrator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'testPackageId': ?testPackageId,
      'testRunnerClass': ?testRunnerClass,
      'testTargets': ?testTargets,
      'useOrchestrator': ?useOrchestrator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testPackageId: pulumi.decodeOptionalInput(
        map['testPackageId'],
        pulumi.decodeString,
      ),
      testRunnerClass: pulumi.decodeOptionalInput(
        map['testRunnerClass'],
        pulumi.decodeString,
      ),
      testTargets: pulumi.decodeOptionalInput(
        map['testTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      useOrchestrator: pulumi.decodeOptionalInput(
        map['useOrchestrator'],
        pulumi.decodeBool,
      ),
    );
  }
}
