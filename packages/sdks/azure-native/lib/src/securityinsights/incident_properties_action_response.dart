// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'incident_label_response.dart';
import 'incident_owner_info_response.dart';

class const IncidentPropertiesActionResponse({
  /// The reason the incident was closed
  final pulumi.Input<String?>? classification,

  /// Describes the reason the incident was closed.
  final pulumi.Input<String?>? classificationComment,

  /// The classification reason the incident was closed with
  final pulumi.Input<String?>? classificationReason,

  /// List of labels to add to the incident.
  final pulumi.Input<List<IncidentLabelResponse>?>? labels,

  /// Information on the user an incident is assigned to
  final pulumi.Input<IncidentOwnerInfoResponse?>? owner,

  /// The severity of the incident
  final pulumi.Input<String?>? severity,

  /// The status of the incident
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': ?classification,
      'classificationComment': ?classificationComment,
      'classificationReason': ?classificationReason,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<IncidentLabelResponse>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  IncidentLabelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'owner':
          ?pulumi.Input.mapOptionalInputValue<
            IncidentOwnerInfoResponse,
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
        pulumi.decodeString,
      ),
      classificationComment: pulumi.decodeOptionalInput(
        map['classificationComment'],
        pulumi.decodeString,
      ),
      classificationReason: pulumi.decodeOptionalInput(
        map['classificationReason'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) =>
            pulumi.decodeObjectList(value, IncidentLabelResponse.fromMap),
      ),
      owner: pulumi.decodeOptionalObjectInput(
        map['owner'],
        IncidentOwnerInfoResponse.fromMap,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
