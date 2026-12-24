// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents security alert timeline item.
class const SecurityAlertTimelineItemResponse({
  /// The name of the alert type.
  required final pulumi.Input<String> alertType,

  /// The alert azure resource id.
  required final pulumi.Input<String> azureResourceId,

  /// The alert description.
  final pulumi.Input<String?>? description,

  /// The alert name.
  required final pulumi.Input<String> displayName,

  /// The alert end time.
  required final pulumi.Input<String> endTimeUtc,

  /// The intent of the alert.
  required final pulumi.Input<String> intent,

  /// The entity query kind
  /// Expected value is 'SecurityAlert'.
  required final pulumi.Input<String> kind,

  /// The alert product name.
  final pulumi.Input<String?>? productName,

  /// The alert severity.
  required final pulumi.Input<String> severity,

  /// The alert start time.
  required final pulumi.Input<String> startTimeUtc,

  /// The techniques of the alert.
  final pulumi.Input<List<String>?>? techniques,

  /// The alert generated time.
  required final pulumi.Input<String> timeGenerated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertType': alertType,
      'azureResourceId': azureResourceId,
      'description': ?description,
      'displayName': displayName,
      'endTimeUtc': endTimeUtc,
      'intent': intent,
      'kind': kind,
      'productName': ?productName,
      'severity': severity,
      'startTimeUtc': startTimeUtc,
      'techniques': ?techniques,
      'timeGenerated': timeGenerated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertType: pulumi.decodeInput(map['alertType'], pulumi.decodeString),
      azureResourceId: pulumi.decodeInput(
        map['azureResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      intent: pulumi.decodeInput(map['intent'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      productName: pulumi.decodeOptionalInput(
        map['productName'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      techniques: pulumi.decodeOptionalInput(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeGenerated: pulumi.decodeInput(
        map['timeGenerated'],
        pulumi.decodeString,
      ),
    );
  }
}
