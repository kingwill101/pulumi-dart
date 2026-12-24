// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchExecution({
  /// The date and time that the launch ended.
  final pulumi.Input<String?>? endedTime,

  /// The date and time that the launch started.
  final pulumi.Input<String?>? startedTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endedTime': ?endedTime,
      'startedTime': ?startedTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endedTime: pulumi.decodeOptionalInput(
        map['endedTime'],
        pulumi.decodeString,
      ),
      startedTime: pulumi.decodeOptionalInput(
        map['startedTime'],
        pulumi.decodeString,
      ),
    );
  }
}
