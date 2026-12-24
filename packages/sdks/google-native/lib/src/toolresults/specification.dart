// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_test.dart';
import 'ios_test.dart';

/// The details about how to run the execution.
class const Specification({
  /// An Android mobile test execution specification.
  final pulumi.Input<AndroidTest?>? androidTest,

  /// An iOS mobile test execution specification.
  final pulumi.Input<IosTest?>? iosTest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidTest':
          ?pulumi.Input.mapOptionalInputValue<
            AndroidTest,
            Map<String, dynamic>
          >(androidTest, (value) => value.toMap()),
      'iosTest':
          ?pulumi.Input.mapOptionalInputValue<IosTest, Map<String, dynamic>>(
            iosTest,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidTest: pulumi.decodeOptionalObjectInput(
        map['androidTest'],
        AndroidTest.fromMap,
      ),
      iosTest: pulumi.decodeOptionalObjectInput(
        map['iosTest'],
        IosTest.fromMap,
      ),
    );
  }
}
