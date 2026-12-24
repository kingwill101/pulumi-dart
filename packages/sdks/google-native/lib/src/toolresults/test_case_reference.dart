// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A reference to a test case. Test case references are canonically ordered lexicographically by these three factors: * First, by test_suite_name. * Second, by class_name. * Third, by name.
class const TestCaseReference({
  /// The name of the class.
  final pulumi.Input<String?>? className,

  /// The name of the test case. Required.
  final pulumi.Input<String?>? name,

  /// The name of the test suite to which this test case belongs.
  final pulumi.Input<String?>? testSuiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'className': ?className,
      'name': ?name,
      'testSuiteName': ?testSuiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      className: pulumi.decodeOptionalInput(
        map['className'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      testSuiteName: pulumi.decodeOptionalInput(
        map['testSuiteName'],
        pulumi.decodeString,
      ),
    );
  }
}
