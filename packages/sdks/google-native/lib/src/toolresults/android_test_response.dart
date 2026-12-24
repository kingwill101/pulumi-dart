// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_app_info_response.dart';
import 'android_instrumentation_test_response.dart';
import 'android_robo_test_response.dart';
import 'duration_response.dart';

/// An Android mobile test specification.
class const AndroidTestResponse({
  /// Information about the application under test.
  required final pulumi.Input<AndroidAppInfoResponse> androidAppInfo,

  /// An Android instrumentation test.
  required final pulumi.Input<AndroidInstrumentationTestResponse>
  androidInstrumentationTest,

  /// An Android robo test.
  required final pulumi.Input<AndroidRoboTestResponse> androidRoboTest,

  /// An Android test loop.
  required final pulumi.Input<Map<String, dynamic>> androidTestLoop,

  /// Max time a test is allowed to run before it is automatically cancelled.
  required final pulumi.Input<DurationResponse> testTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidAppInfo':
          pulumi.Input.mapInputValue<
            AndroidAppInfoResponse,
            Map<String, dynamic>
          >(androidAppInfo, (value) => value.toMap()),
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
      'androidTestLoop': androidTestLoop,
      'testTimeout':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            testTimeout,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidAppInfo: pulumi.decodeObjectInput(
        map['androidAppInfo'],
        AndroidAppInfoResponse.fromMap,
      ),
      androidInstrumentationTest: pulumi.decodeObjectInput(
        map['androidInstrumentationTest'],
        AndroidInstrumentationTestResponse.fromMap,
      ),
      androidRoboTest: pulumi.decodeObjectInput(
        map['androidRoboTest'],
        AndroidRoboTestResponse.fromMap,
      ),
      androidTestLoop: pulumi.decodeInput(
        map['androidTestLoop'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      testTimeout: pulumi.decodeObjectInput(
        map['testTimeout'],
        DurationResponse.fromMap,
      ),
    );
  }
}
