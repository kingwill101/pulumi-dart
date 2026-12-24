// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_log_alert_criteria_resource_health.dart';
import 'activity_log_alert_criteria_service_health.dart';

class const ActivityLogAlertCriteria({
  /// The email address or Azure Active Directory identifier of the user who performed the operation.
  final pulumi.Input<String?>? caller,

  /// The category of the operation. Possible values are `Administrative`, `Autoscale`, `Policy`, `Recommendation`, `ResourceHealth`, `Security` and `ServiceHealth`.
  required final pulumi.Input<String> category,

  /// The severity level of the event. Possible values are `Verbose`, `Informational`, `Warning`, `Error`, and `Critical`.
  final pulumi.Input<String?>? level,

  /// A list of severity level of the event. Possible values are `Verbose`, `Informational`, `Warning`, `Error`, and `Critical`.
  ///
  /// &gt; **Note:** `level` and `levels` are mutually exclusive.
  final pulumi.Input<List<String>?>? levels,

  /// The Resource Manager Role-Based Access Control operation name. Supported operation should be of the form: `&lt;resourceProvider&gt;/&lt;resourceType&gt;/&lt;operation&gt;`.
  final pulumi.Input<String?>? operationName,

  /// The recommendation category of the event. Possible values are `Cost`, `Reliability`, `OperationalExcellence`, `HighAvailability`, `Performance` and `Security`.
  final pulumi.Input<String?>? recommendationCategory,

  /// The recommendation impact of the event. Possible values are `High`, `Medium` and `Low`.
  ///
  /// &gt; **Note:** The `recommendationType`, `recommendationCategory`, and `recommendationImpact` fields can only be defined if the `category` field has been set to `Recommendation`.
  final pulumi.Input<String?>? recommendationImpact,

  /// The recommendation type of the event.
  final pulumi.Input<String?>? recommendationType,

  /// The name of resource group monitored by the activity log alert.
  final pulumi.Input<String?>? resourceGroup,

  /// A list of names of resource groups monitored by the activity log alert.
  ///
  /// &gt; **Note:** `resourceGroup` and `resourceGroups` are mutually exclusive.
  final pulumi.Input<List<String>?>? resourceGroups,

  /// A block to define fine grain resource health settings.
  final pulumi.Input<ActivityLogAlertCriteriaResourceHealth?>? resourceHealth,

  /// The specific resource monitored by the activity log alert. It should be within one of the `scopes`.
  final pulumi.Input<String?>? resourceId,

  /// A list of specific resources monitored by the activity log alert. It should be within one of the `scopes`.
  ///
  /// &gt; **Note:** `resourceId` and `resourceIds` are mutually exclusive.
  final pulumi.Input<List<String>?>? resourceIds,

  /// The name of the resource provider monitored by the activity log alert.
  final pulumi.Input<String?>? resourceProvider,

  /// A list of names of resource providers monitored by the activity log alert.
  ///
  /// &gt; **Note:** `resourceProvider` and `resourceProviders` are mutually exclusive.
  final pulumi.Input<List<String>?>? resourceProviders,

  /// The resource type monitored by the activity log alert.
  final pulumi.Input<String?>? resourceType,

  /// A list of resource types monitored by the activity log alert.
  ///
  /// &gt; **Note:** `resourceType` and `resourceTypes` are mutually exclusive.
  final pulumi.Input<List<String>?>? resourceTypes,

  /// A block to define fine grain service health settings.
  final pulumi.Input<ActivityLogAlertCriteriaServiceHealth?>? serviceHealth,

  /// The status of the event. For example, `Started`, `Failed`, or `Succeeded`.
  final pulumi.Input<String?>? status,

  /// A list of status of the event. For example, `Started`, `Failed`, or `Succeeded`.
  ///
  /// &gt; **Note:** `status` and `statuses` are mutually exclusive.
  final pulumi.Input<List<String>?>? statuses,

  /// The sub status of the event.
  final pulumi.Input<String?>? subStatus,

  /// A list of sub status of the event.
  ///
  /// &gt; **Note:** `subStatus` and `subStatuses` are mutually exclusive.
  final pulumi.Input<List<String>?>? subStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caller': ?caller,
      'category': category,
      'level': ?level,
      'levels': ?levels,
      'operationName': ?operationName,
      'recommendationCategory': ?recommendationCategory,
      'recommendationImpact': ?recommendationImpact,
      'recommendationType': ?recommendationType,
      'resourceGroup': ?resourceGroup,
      'resourceGroups': ?resourceGroups,
      'resourceHealth':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityLogAlertCriteriaResourceHealth,
            Map<String, dynamic>
          >(resourceHealth, (value) => value.toMap()),
      'resourceId': ?resourceId,
      'resourceIds': ?resourceIds,
      'resourceProvider': ?resourceProvider,
      'resourceProviders': ?resourceProviders,
      'resourceType': ?resourceType,
      'resourceTypes': ?resourceTypes,
      'serviceHealth':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityLogAlertCriteriaServiceHealth,
            Map<String, dynamic>
          >(serviceHealth, (value) => value.toMap()),
      'status': ?status,
      'statuses': ?statuses,
      'subStatus': ?subStatus,
      'subStatuses': ?subStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caller: pulumi.decodeOptionalInput(map['caller'], pulumi.decodeString),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      levels: pulumi.decodeOptionalInput(
        map['levels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operationName: pulumi.decodeOptionalInput(
        map['operationName'],
        pulumi.decodeString,
      ),
      recommendationCategory: pulumi.decodeOptionalInput(
        map['recommendationCategory'],
        pulumi.decodeString,
      ),
      recommendationImpact: pulumi.decodeOptionalInput(
        map['recommendationImpact'],
        pulumi.decodeString,
      ),
      recommendationType: pulumi.decodeOptionalInput(
        map['recommendationType'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceGroups: pulumi.decodeOptionalInput(
        map['resourceGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceHealth: pulumi.decodeOptionalObjectInput(
        map['resourceHealth'],
        ActivityLogAlertCriteriaResourceHealth.fromMap,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceIds: pulumi.decodeOptionalInput(
        map['resourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceProvider: pulumi.decodeOptionalInput(
        map['resourceProvider'],
        pulumi.decodeString,
      ),
      resourceProviders: pulumi.decodeOptionalInput(
        map['resourceProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceHealth: pulumi.decodeOptionalObjectInput(
        map['serviceHealth'],
        ActivityLogAlertCriteriaServiceHealth.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subStatus: pulumi.decodeOptionalInput(
        map['subStatus'],
        pulumi.decodeString,
      ),
      subStatuses: pulumi.decodeOptionalInput(
        map['subStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
