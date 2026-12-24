// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UptimeCheckConfigHttpCheckAcceptedResponseStatusCode({
  /// A class of status codes to accept.
  /// Possible values are: `STATUS_CLASS_1XX`, `STATUS_CLASS_2XX`, `STATUS_CLASS_3XX`, `STATUS_CLASS_4XX`, `STATUS_CLASS_5XX`, `STATUS_CLASS_ANY`.
  final pulumi.Input<String?>? statusClass,

  /// A status code to accept.
  final pulumi.Input<int?>? statusValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statusClass': ?statusClass,
      'statusValue': ?statusValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusClass: pulumi.decodeOptionalInput(
        map['statusClass'],
        pulumi.decodeString,
      ),
      statusValue: pulumi.decodeOptionalInput(
        map['statusValue'],
        pulumi.decodeInt,
      ),
    );
  }
}
