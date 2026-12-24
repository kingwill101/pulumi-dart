// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_instrumentation_test_response.dart';
import 'android_robo_test_response.dart';
import 'android_test_loop_response.dart';
import 'ios_robo_test_response.dart';
import 'ios_test_loop_response.dart';
import 'ios_test_setup_response.dart';
import 'ios_xc_test_response.dart';
import 'test_setup_response.dart';

/// A description of how to run the test.
class const TestSpecificationResponse({
  /// An Android instrumentation test.
  required final pulumi.Input<AndroidInstrumentationTestResponse>
  androidInstrumentationTest,

  /// An Android robo test.
  required final pulumi.Input<AndroidRoboTestResponse> androidRoboTest,

  /// An Android Application with a Test Loop.
  required final pulumi.Input<AndroidTestLoopResponse> androidTestLoop,

  /// Disables performance metrics recording. May reduce test latency.
  required final pulumi.Input<bool> disablePerformanceMetrics,

  /// Disables video recording. May reduce test latency.
  required final pulumi.Input<bool> disableVideoRecording,

  /// An iOS Robo test.
  required final pulumi.Input<IosRoboTestResponse> iosRoboTest,

  /// An iOS application with a test loop.
  required final pulumi.Input<IosTestLoopResponse> iosTestLoop,

  /// Test setup requirements for iOS.
  required final pulumi.Input<IosTestSetupResponse> iosTestSetup,

  /// An iOS XCTest, via an .xctestrun file.
  required final pulumi.Input<IosXcTestResponse> iosXcTest,

  /// Test setup requirements for Android e.g. files to install, bootstrap scripts.
  required final pulumi.Input<TestSetupResponse> testSetup,

  /// Max time a test execution is allowed to run before it is automatically cancelled. The default value is 5 min.
  required final pulumi.Input<String> testTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidInstrumentationTest':
          pulumi.Input.mapInputValue<
            AndroidInstrumentationTestResponse,
            Map<String, dynamic>
          >(androidInstrumentationTest, (value) => value.toMap()),
      'androidRoboTest':
          pulumi.Input.mapInputValue<
            AndroidRoboTestResponse,
            Map<String, dynamic>
          >(androidRoboTest, (value) => value.toMap()),
      'androidTestLoop':
          pulumi.Input.mapInputValue<
            AndroidTestLoopResponse,
            Map<String, dynamic>
          >(androidTestLoop, (value) => value.toMap()),
      'disablePerformanceMetrics': disablePerformanceMetrics,
      'disableVideoRecording': disableVideoRecording,
      'iosRoboTest':
          pulumi.Input.mapInputValue<IosRoboTestResponse, Map<String, dynamic>>(
            iosRoboTest,
            (value) => value.toMap(),
          ),
      'iosTestLoop':
          pulumi.Input.mapInputValue<IosTestLoopResponse, Map<String, dynamic>>(
            iosTestLoop,
            (value) => value.toMap(),
          ),
      'iosTestSetup':
          pulumi.Input.mapInputValue<
            IosTestSetupResponse,
            Map<String, dynamic>
          >(iosTestSetup, (value) => value.toMap()),
      'iosXcTest':
          pulumi.Input.mapInputValue<IosXcTestResponse, Map<String, dynamic>>(
            iosXcTest,
            (value) => value.toMap(),
          ),
      'testSetup':
          pulumi.Input.mapInputValue<TestSetupResponse, Map<String, dynamic>>(
            testSetup,
            (value) => value.toMap(),
          ),
      'testTimeout': testTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidInstrumentationTest: pulumi.decodeObjectInput(
        map['androidInstrumentationTest'],
        AndroidInstrumentationTestResponse.fromMap,
      ),
      androidRoboTest: pulumi.decodeObjectInput(
        map['androidRoboTest'],
        AndroidRoboTestResponse.fromMap,
      ),
      androidTestLoop: pulumi.decodeObjectInput(
        map['androidTestLoop'],
        AndroidTestLoopResponse.fromMap,
      ),
      disablePerformanceMetrics: pulumi.decodeInput(
        map['disablePerformanceMetrics'],
        pulumi.decodeBool,
      ),
      disableVideoRecording: pulumi.decodeInput(
        map['disableVideoRecording'],
        pulumi.decodeBool,
      ),
      iosRoboTest: pulumi.decodeObjectInput(
        map['iosRoboTest'],
        IosRoboTestResponse.fromMap,
      ),
      iosTestLoop: pulumi.decodeObjectInput(
        map['iosTestLoop'],
        IosTestLoopResponse.fromMap,
      ),
      iosTestSetup: pulumi.decodeObjectInput(
        map['iosTestSetup'],
        IosTestSetupResponse.fromMap,
      ),
      iosXcTest: pulumi.decodeObjectInput(
        map['iosXcTest'],
        IosXcTestResponse.fromMap,
      ),
      testSetup: pulumi.decodeObjectInput(
        map['testSetup'],
        TestSetupResponse.fromMap,
      ),
      testTimeout: pulumi.decodeInput(map['testTimeout'], pulumi.decodeString),
    );
  }
}
