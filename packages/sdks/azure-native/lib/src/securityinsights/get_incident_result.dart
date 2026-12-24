// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'incident_additional_data_response.dart';
import 'incident_label_response.dart';
import 'incident_owner_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIncident.
class const GetIncidentResult({
  /// Additional data on the incident
  final IncidentAdditionalDataResponse? additionalData,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The reason the incident was closed
  final String? classification,

  /// Describes the reason the incident was closed
  final String? classificationComment,

  /// The classification reason the incident was closed with
  final String? classificationReason,

  /// The time the incident was created
  final String? createdTimeUtc,

  /// The description of the incident
  final String? description,

  /// Etag of the azure resource
  final String? etag,

  /// The time of the first activity in the incident
  final String? firstActivityTimeUtc,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// A sequential number
  final int? incidentNumber,

  /// The deep-link url to the incident in Azure portal
  final String? incidentUrl,

  /// List of labels relevant to this incident
  final List<IncidentLabelResponse>? labels,

  /// The time of the last activity in the incident
  final String? lastActivityTimeUtc,

  /// The last time the incident was updated
  final String? lastModifiedTimeUtc,

  /// The name of the resource
  final String? name,

  /// Describes a user that the incident is assigned to
  final IncidentOwnerInfoResponse? owner,

  /// The incident ID assigned by the incident provider
  final String? providerIncidentId,

  /// The name of the source provider that generated the incident
  final String? providerName,

  /// List of resource ids of Analytic rules related to the incident
  final List<String>? relatedAnalyticRuleIds,

  /// The severity of the incident
  final String? severity,

  /// The status of the incident
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The title of the incident
  final String? title,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData': ?additionalData?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'classification': ?classification,
      'classificationComment': ?classificationComment,
      'classificationReason': ?classificationReason,
      'createdTimeUtc': ?createdTimeUtc,
      'description': ?description,
      'etag': ?etag,
      'firstActivityTimeUtc': ?firstActivityTimeUtc,
      'id': ?id,
      'incidentNumber': ?incidentNumber,
      'incidentUrl': ?incidentUrl,
      'labels': ?switch (labels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IncidentLabelResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'lastActivityTimeUtc': ?lastActivityTimeUtc,
      'lastModifiedTimeUtc': ?lastModifiedTimeUtc,
      'name': ?name,
      'owner': ?owner?.toMap(),
      'providerIncidentId': ?providerIncidentId,
      'providerName': ?providerName,
      'relatedAnalyticRuleIds': ?relatedAnalyticRuleIds,
      'severity': ?severity,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'title': ?title,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeNullableObject(
        map['additionalData'],
        IncidentAdditionalDataResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      classification: pulumi.decodeOptional(
        map['classification'],
        pulumi.decodeString,
      ),
      classificationComment: pulumi.decodeOptional(
        map['classificationComment'],
        pulumi.decodeString,
      ),
      classificationReason: pulumi.decodeOptional(
        map['classificationReason'],
        pulumi.decodeString,
      ),
      createdTimeUtc: pulumi.decodeOptional(
        map['createdTimeUtc'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      firstActivityTimeUtc: pulumi.decodeOptional(
        map['firstActivityTimeUtc'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      incidentNumber: pulumi.decodeOptional(
        map['incidentNumber'],
        pulumi.decodeInt,
      ),
      incidentUrl: pulumi.decodeOptional(
        map['incidentUrl'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) =>
            pulumi.decodeObjectList(value, IncidentLabelResponse.fromMap),
      ),
      lastActivityTimeUtc: pulumi.decodeOptional(
        map['lastActivityTimeUtc'],
        pulumi.decodeString,
      ),
      lastModifiedTimeUtc: pulumi.decodeOptional(
        map['lastModifiedTimeUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeNullableObject(
        map['owner'],
        IncidentOwnerInfoResponse.fromMap,
      ),
      providerIncidentId: pulumi.decodeOptional(
        map['providerIncidentId'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeOptional(
        map['providerName'],
        pulumi.decodeString,
      ),
      relatedAnalyticRuleIds: pulumi.decodeOptional(
        map['relatedAnalyticRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
