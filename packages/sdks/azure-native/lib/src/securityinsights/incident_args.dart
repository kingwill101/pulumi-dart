// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'incident_label.dart';
import 'incident_owner_info.dart';

/// {@template pulumi_securityinsights_incident_args_doc}
/// The set of arguments for Incident.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_incident_args_doc}
class const IncidentArgs({
  /// The reason the incident was closed
  final pulumi.Input<dynamic>? classification,

  /// Describes the reason the incident was closed
  final pulumi.Input<String?>? classificationComment,

  /// The classification reason the incident was closed with
  final pulumi.Input<dynamic>? classificationReason,

  /// The description of the incident
  final pulumi.Input<String?>? description,

  /// The time of the first activity in the incident
  final pulumi.Input<String?>? firstActivityTimeUtc,

  /// Incident ID
  final pulumi.Input<String?>? incidentId,

  /// List of labels relevant to this incident
  final pulumi.Input<List<IncidentLabel>?>? labels,

  /// The time of the last activity in the incident
  final pulumi.Input<String?>? lastActivityTimeUtc,

  /// Describes a user that the incident is assigned to
  final pulumi.Input<IncidentOwnerInfo?>? owner,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The severity of the incident
  required final pulumi.Input<dynamic> severity,

  /// The status of the incident
  required final pulumi.Input<dynamic> status,

  /// The title of the incident
  required final pulumi.Input<String> title,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': ?classification,
      'classificationComment': ?classificationComment,
      'classificationReason': ?classificationReason,
      'description': ?description,
      'firstActivityTimeUtc': ?firstActivityTimeUtc,
      'incidentId': ?incidentId,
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
      'lastActivityTimeUtc': ?lastActivityTimeUtc,
      'owner':
          ?pulumi.Input.mapOptionalInputValue<
            IncidentOwnerInfo,
            Map<String, dynamic>
          >(owner, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'severity': severity,
      'status': status,
      'title': title,
      'workspaceName': workspaceName,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      firstActivityTimeUtc: pulumi.decodeOptionalInput(
        map['firstActivityTimeUtc'],
        pulumi.decodeString,
      ),
      incidentId: pulumi.decodeOptionalInput(
        map['incidentId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, IncidentLabel.fromMap),
      ),
      lastActivityTimeUtc: pulumi.decodeOptionalInput(
        map['lastActivityTimeUtc'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeOptionalObjectInput(
        map['owner'],
        IncidentOwnerInfo.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], (value) => value),
      status: pulumi.decodeInput(map['status'], (value) => value),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
