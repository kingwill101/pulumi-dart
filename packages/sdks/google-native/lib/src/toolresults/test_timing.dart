// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration.dart';

/// Testing timing break down to know phases.
class const TestTiming({
  /// How long it took to run the test process. - In response: present if previously set. - In create/update request: optional
  final pulumi.Input<Duration?>? testProcessDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'testProcessDuration':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            testProcessDuration,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testProcessDuration: pulumi.decodeOptionalObjectInput(
        map['testProcessDuration'],
        Duration.fromMap,
      ),
    );
  }
}
