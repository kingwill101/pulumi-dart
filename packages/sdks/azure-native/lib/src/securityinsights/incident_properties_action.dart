// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'incident_label.dart';
import 'incident_owner_info.dart';

class const IncidentPropertiesAction({
  /// The reason the incident was closed
  final pulumi.Input<dynamic>? classification,

  /// Describes the reason the incident was closed.
  final pulumi.Input<String?>? classificationComment,

  /// The classification reason the incident was closed with
  final pulumi.Input<dynamic>? classificationReason,

  /// List of labels to add to the incident.
  final pulumi.Input<List<IncidentLabel>?>? labels,

  /// Information on the user an incident is assigned to
  final pulumi.Input<IncidentOwnerInfo?>? owner,

  /// The severity of the incident
  final pulumi.Input<dynamic>? severity,

  /// The status of the incident
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': ?classification,
      'classificationComment': ?classificationComment,
      'classificationReason': ?classificationReason,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<IncidentLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<IncidentLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'owner':
          ?pulumi.Input.mapOptionalInputValue<
            IncidentOwnerInfo,
            Map<String, dynamic>
          >(owner, (value) => value.toMap()),
      'severity': ?severity,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeOptionalInput(
        map['classification'],
        (value) => value,
      ),
      classificationComment: pulumi.decodeOptionalInput(
        map['classificationComment'],
        pulumi.decodeString,
      ),
      classificationReason: pulumi.decodeOptionalInput(
        map['classificationReason'],
        (value) => value,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, IncidentLabel.fromMap),
      ),
      owner: pulumi.decodeOptionalObjectInput(
        map['owner'],
        IncidentOwnerInfo.fromMap,
      ),
      severity: pulumi.decodeOptionalInput(map['severity'], (value) => value),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
