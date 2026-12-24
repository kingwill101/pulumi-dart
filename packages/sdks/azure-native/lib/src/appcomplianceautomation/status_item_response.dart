// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Single status.
class const StatusItemResponse({
  /// Status name - e.g. "Active", "Failed".
  final pulumi.Input<String?>? statusName,

  /// Status value. e.g. "100", or "100%".
  final pulumi.Input<String?>? statusValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statusName': ?statusName,
      'statusValue': ?statusValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusName: pulumi.decodeOptionalInput(
        map['statusName'],
        pulumi.decodeString,
      ),
      statusValue: pulumi.decodeOptionalInput(
        map['statusValue'],
        pulumi.decodeString,
      ),
    );
  }
}
