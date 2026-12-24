// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Error contract returned when some exception occurs in Rest API.
class const HealthErrorDetailsResponse({
  /// Gets the appliance name.
  required final pulumi.Input<String> applianceName,

  /// Gets the error name.
  required final pulumi.Input<String> code,

  /// Gets discovery scope for which             error is encountered.
  required final pulumi.Input<String> discoveryScope,

  /// Gets the error ID.
  required final pulumi.Input<double> id,

  /// Gets the error message.
  required final pulumi.Input<String> message,

  /// Gets the message parameters.
  required final pulumi.Input<Map<String, String>> messageParameters,

  /// Gets the possible causes of error.
  required final pulumi.Input<String> possibleCauses,

  /// Gets the recommended action to resolve error.
  required final pulumi.Input<String> recommendedAction,

  /// Gets run as account id used while performing discovery             of entity.
  required final pulumi.Input<String> runAsAccountId,

  /// Gets the error severity.
  required final pulumi.Input<String> severity,

  /// Gets the error source.
  required final pulumi.Input<String> source,

  /// Gets the error summary message.
  required final pulumi.Input<String> summaryMessage,

  /// Gets the time stamp when the error was updated.
  required final pulumi.Input<String> updatedTimeStamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceName': applianceName,
      'code': code,
      'discoveryScope': discoveryScope,
      'id': id,
      'message': message,
      'messageParameters': messageParameters,
      'possibleCauses': possibleCauses,
      'recommendedAction': recommendedAction,
      'runAsAccountId': runAsAccountId,
      'severity': severity,
      'source': source,
      'summaryMessage': summaryMessage,
      'updatedTimeStamp': updatedTimeStamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceName: pulumi.decodeInput(
        map['applianceName'],
        pulumi.decodeString,
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      discoveryScope: pulumi.decodeInput(
        map['discoveryScope'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      messageParameters: pulumi.decodeInput(
        map['messageParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      possibleCauses: pulumi.decodeInput(
        map['possibleCauses'],
        pulumi.decodeString,
      ),
      recommendedAction: pulumi.decodeInput(
        map['recommendedAction'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      summaryMessage: pulumi.decodeInput(
        map['summaryMessage'],
        pulumi.decodeString,
      ),
      updatedTimeStamp: pulumi.decodeInput(
        map['updatedTimeStamp'],
        pulumi.decodeString,
      ),
    );
  }
}
