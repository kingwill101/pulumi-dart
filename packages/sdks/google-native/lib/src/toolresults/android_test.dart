// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_app_info.dart';
import 'android_instrumentation_test.dart';
import 'android_robo_test.dart';
import 'duration.dart';

/// An Android mobile test specification.
class const AndroidTest({
  /// Information about the application under test.
  final pulumi.Input<AndroidAppInfo?>? androidAppInfo,

  /// An Android instrumentation test.
  final pulumi.Input<AndroidInstrumentationTest?>? androidInstrumentationTest,

  /// An Android robo test.
  final pulumi.Input<AndroidRoboTest?>? androidRoboTest,

  /// An Android test loop.
  final pulumi.Input<Map<String, dynamic>?>? androidTestLoop,

  /// Max time a test is allowed to run before it is automatically cancelled.
  final pulumi.Input<Duration?>? testTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidAppInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AndroidAppInfo,
            Map<String, dynamic>
          >(androidAppInfo, (value) => value.toMap()),
      'androidInstrumentationTest':
          ?pulumi.Input.mapOptionalInputValue<
            AndroidInstrumentationTest,
            Map<String, dynamic>
          >(androidInstrumentationTest, (value) => value.toMap()),
      'androidRoboTest':
          ?pulumi.Input.mapOptionalInputValue<
            AndroidRoboTest,
            Map<String, dynamic>
          >(androidRoboTest, (value) => value.toMap()),
      'androidTestLoop': ?androidTestLoop,
      'testTimeout':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            testTimeout,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidAppInfo: pulumi.decodeOptionalObjectInput(
        map['androidAppInfo'],
        AndroidAppInfo.fromMap,
      ),
      androidInstrumentationTest: pulumi.decodeOptionalObjectInput(
        map['androidInstrumentationTest'],
        AndroidInstrumentationTest.fromMap,
      ),
      androidRoboTest: pulumi.decodeOptionalObjectInput(
        map['androidRoboTest'],
        AndroidRoboTest.fromMap,
      ),
      androidTestLoop: pulumi.decodeOptionalInput(
        map['androidTestLoop'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      testTimeout: pulumi.decodeOptionalObjectInput(
        map['testTimeout'],
        Duration.fromMap,
      ),
    );
  }
}
