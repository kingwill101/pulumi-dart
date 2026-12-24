// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ObservatoryScheduledTestTestDesktopReportError({
  /// The error code of the Lighthouse result.
  /// Available values: "NOT*REACHABLE", "DNS*FAILURE", "NOT*HTML", "LIGHTHOUSE*TIMEOUT", "UNKNOWN".
  final pulumi.Input<String?>? code,

  /// Detailed error message.
  final pulumi.Input<String?>? detail,

  /// The final URL displayed to the user.
  final pulumi.Input<String?>? finalDisplayedUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'detail': ?detail,
      'finalDisplayedUrl': ?finalDisplayedUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      detail: pulumi.decodeOptionalInput(map['detail'], pulumi.decodeString),
      finalDisplayedUrl: pulumi.decodeOptionalInput(
        map['finalDisplayedUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
