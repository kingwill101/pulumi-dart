// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response.dart';
import 'ios_app_info_response.dart';
import 'ios_test_loop_response.dart';
import 'ios_xc_test_response.dart';

/// A iOS mobile test specification
class const IosTestResponse({
  /// Information about the application under test.
  required final pulumi.Input<IosAppInfoResponse> iosAppInfo,

  /// An iOS Robo test.
  required final pulumi.Input<Map<String, dynamic>> iosRoboTest,

  /// An iOS test loop.
  required final pulumi.Input<IosTestLoopResponse> iosTestLoop,

  /// An iOS XCTest.
  required final pulumi.Input<IosXcTestResponse> iosXcTest,

  /// Max time a test is allowed to run before it is automatically cancelled.
  required final pulumi.Input<DurationResponse> testTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iosAppInfo':
          pulumi.Input.mapInputValue<IosAppInfoResponse, Map<String, dynamic>>(
            iosAppInfo,
            (value) => value.toMap(),
          ),
      'iosRoboTest': iosRoboTest,
      'iosTestLoop':
          pulumi.Input.mapInputValue<IosTestLoopResponse, Map<String, dynamic>>(
            iosTestLoop,
            (value) => value.toMap(),
          ),
      'iosXcTest':
          pulumi.Input.mapInputValue<IosXcTestResponse, Map<String, dynamic>>(
            iosXcTest,
            (value) => value.toMap(),
          ),
      'testTimeout':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            testTimeout,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iosAppInfo: pulumi.decodeObjectInput(
        map['iosAppInfo'],
        IosAppInfoResponse.fromMap,
      ),
      iosRoboTest: pulumi.decodeInput(
        map['iosRoboTest'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      iosTestLoop: pulumi.decodeObjectInput(
        map['iosTestLoop'],
        IosTestLoopResponse.fromMap,
      ),
      iosXcTest: pulumi.decodeObjectInput(
        map['iosXcTest'],
        IosXcTestResponse.fromMap,
      ),
      testTimeout: pulumi.decodeObjectInput(
        map['testTimeout'],
        DurationResponse.fromMap,
      ),
    );
  }
}
