// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthomationRuleActionIncident({
  /// The classification of the incident, when closing it. Possible values are: `BenignPositive_SuspiciousButExpected`, `FalsePositive_InaccurateData`, `FalsePositive_IncorrectAlertLogic`, `TruePositive_SuspiciousActivity` and `Undetermined`.
  ///
  /// &gt; **Note:** The `classification` is required when `status` is `Closed`.
  final pulumi.Input<String?>? classification,

  /// The comment why the incident is to be closed.
  ///
  /// &gt; **Note:** The `classificationComment` is allowed to set only when `status` is `Closed`.
  final pulumi.Input<String?>? classificationComment,

  /// Specifies a list of labels to add to the incident.
  final pulumi.Input<List<String>?>? labels,

  /// The execution order of this action.
  required final pulumi.Input<int> order,

  /// The object ID of the entity this incident is assigned to.
  final pulumi.Input<String?>? ownerId,

  /// The severity to add to the incident. Possible values are `High`, `Informational`, `Low` and `Medium`.
  ///
  /// &gt; **Note:** At least one of `status`, `labels`, `ownerId` and `severity` has to be set.
  final pulumi.Input<String?>? severity,

  /// The status to set to the incident. Possible values are: `Active`, `Closed`, `New`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': ?classification,
      'classificationComment': ?classificationComment,
      'labels': ?labels,
      'order': order,
      'ownerId': ?ownerId,
      'severity': ?severity,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeOptionalInput(
        map['classification'],
        pulumi.decodeString,
      ),
      classificationComment: pulumi.decodeOptionalInput(
        map['classificationComment'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
