// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Trigger based on status code.
class const StatusCodesBasedTriggerResponse({
  /// Request Count.
  final pulumi.Input<int?>? count,

  /// Request Path
  final pulumi.Input<String?>? path,

  /// HTTP status code.
  final pulumi.Input<int?>? status,

  /// Request Sub Status.
  final pulumi.Input<int?>? subStatus,

  /// Time interval.
  final pulumi.Input<String?>? timeInterval,

  /// Win32 error code.
  final pulumi.Input<int?>? win32Status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'path': ?path,
      'status': ?status,
      'subStatus': ?subStatus,
      'timeInterval': ?timeInterval,
      'win32Status': ?win32Status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeInt),
      subStatus: pulumi.decodeOptionalInput(map['subStatus'], pulumi.decodeInt),
      timeInterval: pulumi.decodeOptionalInput(
        map['timeInterval'],
        pulumi.decodeString,
      ),
      win32Status: pulumi.decodeOptionalInput(
        map['win32Status'],
        pulumi.decodeInt,
      ),
    );
  }
}
