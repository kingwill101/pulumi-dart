// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedFailureDetails({
  /// (Output)
  /// errorAction contains the user action prescribed for remediation of feed
  /// error.
  final pulumi.Input<String?>? errorAction,

  /// (Output)
  /// errorCause contains the information regarding the failure cause.
  final pulumi.Input<String?>? errorCause,

  /// (Output)
  /// errorCode contains the error code for the feed. The field is populated for
  /// the feeds with failed status.
  final pulumi.Input<String?>? errorCode,

  /// (Output)
  /// httpErrorCode contains the HTTP error code for the feed failure.
  /// feed transfer failure may or may not result in http error code.
  final pulumi.Input<int?>? httpErrorCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorAction': ?errorAction,
      'errorCause': ?errorCause,
      'errorCode': ?errorCode,
      'httpErrorCode': ?httpErrorCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorAction: pulumi.decodeOptionalInput(
        map['errorAction'],
        pulumi.decodeString,
      ),
      errorCause: pulumi.decodeOptionalInput(
        map['errorCause'],
        pulumi.decodeString,
      ),
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      httpErrorCode: pulumi.decodeOptionalInput(
        map['httpErrorCode'],
        pulumi.decodeInt,
      ),
    );
  }
}
