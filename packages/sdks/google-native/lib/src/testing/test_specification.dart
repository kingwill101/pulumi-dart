// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_instrumentation_test.dart';
import 'android_robo_test.dart';
import 'android_test_loop.dart';
import 'ios_robo_test.dart';
import 'ios_test_loop.dart';
import 'ios_test_setup.dart';
import 'ios_xc_test.dart';
import 'test_setup.dart';

/// A description of how to run the test.
class const TestSpecification({
  /// An Android instrumentation test.
  final pulumi.Input<AndroidInstrumentationTest?>? androidInstrumentationTest,

  /// An Android robo test.
  final pulumi.Input<AndroidRoboTest?>? androidRoboTest,

  /// An Android Application with a Test Loop.
  final pulumi.Input<AndroidTestLoop?>? androidTestLoop,

  /// Disables performance metrics recording. May reduce test latency.
  final pulumi.Input<bool?>? disablePerformanceMetrics,

  /// Disables video recording. May reduce test latency.
  final pulumi.Input<bool?>? disableVideoRecording,

  /// An iOS Robo test.
  final pulumi.Input<IosRoboTest?>? iosRoboTest,

  /// An iOS application with a test loop.
  final pulumi.Input<IosTestLoop?>? iosTestLoop,

  /// Test setup requirements for iOS.
  final pulumi.Input<IosTestSetup?>? iosTestSetup,

  /// An iOS XCTest, via an .xctestrun file.
  final pulumi.Input<IosXcTest?>? iosXcTest,

  /// Test setup requirements for Android e.g. files to install, bootstrap scripts.
  final pulumi.Input<TestSetup?>? testSetup,

  /// Max time a test execution is allowed to run before it is automatically cancelled. The default value is 5 min.
  final pulumi.Input<String?>? testTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'androidTestLoop':
          ?pulumi.Input.mapOptionalInputValue<
            AndroidTestLoop,
            Map<String, dynamic>
          >(androidTestLoop, (value) => value.toMap()),
      'disablePerformanceMetrics': ?disablePerformanceMetrics,
      'disableVideoRecording': ?disableVideoRecording,
      'iosRoboTest':
          ?pulumi.Input.mapOptionalInputValue<
            IosRoboTest,
            Map<String, dynamic>
          >(iosRoboTest, (value) => value.toMap()),
      'iosTestLoop':
          ?pulumi.Input.mapOptionalInputValue<
            IosTestLoop,
            Map<String, dynamic>
          >(iosTestLoop, (value) => value.toMap()),
      'iosTestSetup':
          ?pulumi.Input.mapOptionalInputValue<
            IosTestSetup,
            Map<String, dynamic>
          >(iosTestSetup, (value) => value.toMap()),
      'iosXcTest':
          ?pulumi.Input.mapOptionalInputValue<IosXcTest, Map<String, dynamic>>(
            iosXcTest,
            (value) => value.toMap(),
          ),
      'testSetup':
          ?pulumi.Input.mapOptionalInputValue<TestSetup, Map<String, dynamic>>(
            testSetup,
            (value) => value.toMap(),
          ),
      'testTimeout': ?testTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidInstrumentationTest: pulumi.decodeOptionalObjectInput(
        map['androidInstrumentationTest'],
        AndroidInstrumentationTest.fromMap,
      ),
      androidRoboTest: pulumi.decodeOptionalObjectInput(
        map['androidRoboTest'],
        AndroidRoboTest.fromMap,
      ),
      androidTestLoop: pulumi.decodeOptionalObjectInput(
        map['androidTestLoop'],
        AndroidTestLoop.fromMap,
      ),
      disablePerformanceMetrics: pulumi.decodeOptionalInput(
        map['disablePerformanceMetrics'],
        pulumi.decodeBool,
      ),
      disableVideoRecording: pulumi.decodeOptionalInput(
        map['disableVideoRecording'],
        pulumi.decodeBool,
      ),
      iosRoboTest: pulumi.decodeOptionalObjectInput(
        map['iosRoboTest'],
        IosRoboTest.fromMap,
      ),
      iosTestLoop: pulumi.decodeOptionalObjectInput(
        map['iosTestLoop'],
        IosTestLoop.fromMap,
      ),
      iosTestSetup: pulumi.decodeOptionalObjectInput(
        map['iosTestSetup'],
        IosTestSetup.fromMap,
      ),
      iosXcTest: pulumi.decodeOptionalObjectInput(
        map['iosXcTest'],
        IosXcTest.fromMap,
      ),
      testSetup: pulumi.decodeOptionalObjectInput(
        map['testSetup'],
        TestSetup.fromMap,
      ),
      testTimeout: pulumi.decodeOptionalInput(
        map['testTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
