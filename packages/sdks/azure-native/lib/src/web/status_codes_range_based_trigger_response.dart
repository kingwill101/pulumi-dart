// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Trigger based on range of status codes.
class const StatusCodesRangeBasedTriggerResponse({
  /// Request Count.
  final pulumi.Input<int?>? count,
  final pulumi.Input<String?>? path,

  /// HTTP status code.
  final pulumi.Input<String?>? statusCodes,

  /// Time interval.
  final pulumi.Input<String?>? timeInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'path': ?path,
      'statusCodes': ?statusCodes,
      'timeInterval': ?timeInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      statusCodes: pulumi.decodeOptionalInput(
        map['statusCodes'],
        pulumi.decodeString,
      ),
      timeInterval: pulumi.decodeOptionalInput(
        map['timeInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
