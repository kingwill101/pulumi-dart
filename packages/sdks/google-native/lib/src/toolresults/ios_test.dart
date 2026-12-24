// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration.dart';
import 'ios_app_info.dart';
import 'ios_test_loop.dart';
import 'ios_xc_test.dart';

/// A iOS mobile test specification
class const IosTest({
  /// Information about the application under test.
  final pulumi.Input<IosAppInfo?>? iosAppInfo,

  /// An iOS Robo test.
  final pulumi.Input<Map<String, dynamic>?>? iosRoboTest,

  /// An iOS test loop.
  final pulumi.Input<IosTestLoop?>? iosTestLoop,

  /// An iOS XCTest.
  final pulumi.Input<IosXcTest?>? iosXcTest,

  /// Max time a test is allowed to run before it is automatically cancelled.
  final pulumi.Input<Duration?>? testTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iosAppInfo':
          ?pulumi.Input.mapOptionalInputValue<IosAppInfo, Map<String, dynamic>>(
            iosAppInfo,
            (value) => value.toMap(),
          ),
      'iosRoboTest': ?iosRoboTest,
      'iosTestLoop':
          ?pulumi.Input.mapOptionalInputValue<
            IosTestLoop,
            Map<String, dynamic>
          >(iosTestLoop, (value) => value.toMap()),
      'iosXcTest':
          ?pulumi.Input.mapOptionalInputValue<IosXcTest, Map<String, dynamic>>(
            iosXcTest,
            (value) => value.toMap(),
          ),
      'testTimeout':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            testTimeout,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iosAppInfo: pulumi.decodeOptionalObjectInput(
        map['iosAppInfo'],
        IosAppInfo.fromMap,
      ),
      iosRoboTest: pulumi.decodeOptionalInput(
        map['iosRoboTest'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      iosTestLoop: pulumi.decodeOptionalObjectInput(
        map['iosTestLoop'],
        IosTestLoop.fromMap,
      ),
      iosXcTest: pulumi.decodeOptionalObjectInput(
        map['iosXcTest'],
        IosXcTest.fromMap,
      ),
      testTimeout: pulumi.decodeOptionalObjectInput(
        map['testTimeout'],
        Duration.fromMap,
      ),
    );
  }
}
