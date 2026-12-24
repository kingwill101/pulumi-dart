// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Inner error details.
class const InnerErrorResponse({
  /// The internal error message or exception dump.
  final pulumi.Input<String?>? errordetail,

  /// The exception type.
  final pulumi.Input<String?>? exceptiontype,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errordetail': ?errordetail,
      'exceptiontype': ?exceptiontype,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errordetail: pulumi.decodeOptionalInput(
        map['errordetail'],
        pulumi.decodeString,
      ),
      exceptiontype: pulumi.decodeOptionalInput(
        map['exceptiontype'],
        pulumi.decodeString,
      ),
    );
  }
}
