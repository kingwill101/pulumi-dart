// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the error.
class const ErrorResponse({
  /// The error code.
  final pulumi.Input<String?>? code,

  /// The error ID.
  final pulumi.Input<String?>? id,

  /// The detailed error message.
  final pulumi.Input<String?>? message,

  /// The error possible cause.
  final pulumi.Input<String?>? possibleCause,

  /// Gets description of the checkpoint.
  final pulumi.Input<String?>? recommendedAction,

  /// The account ID used to login.
  final pulumi.Input<String?>? runAsAccountId,

  /// Gets description of the severity.
  final pulumi.Input<String?>? severity,

  /// The summarized error message.
  final pulumi.Input<String?>? summaryMessage,

  /// Time when this error was last updated.
  final pulumi.Input<String?>? updatedTimeStamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'id': ?id,
      'message': ?message,
      'possibleCause': ?possibleCause,
      'recommendedAction': ?recommendedAction,
      'runAsAccountId': ?runAsAccountId,
      'severity': ?severity,
      'summaryMessage': ?summaryMessage,
      'updatedTimeStamp': ?updatedTimeStamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      possibleCause: pulumi.decodeOptionalInput(
        map['possibleCause'],
        pulumi.decodeString,
      ),
      recommendedAction: pulumi.decodeOptionalInput(
        map['recommendedAction'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      summaryMessage: pulumi.decodeOptionalInput(
        map['summaryMessage'],
        pulumi.decodeString,
      ),
      updatedTimeStamp: pulumi.decodeOptionalInput(
        map['updatedTimeStamp'],
        pulumi.decodeString,
      ),
    );
  }
}
