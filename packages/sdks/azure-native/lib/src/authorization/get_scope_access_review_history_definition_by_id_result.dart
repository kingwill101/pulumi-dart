// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_review_history_instance_response.dart';
import 'access_review_recurrence_range_response.dart';
import 'access_review_scope_response.dart';
import 'system_data_response.dart';

/// Result data returned by getScopeAccessReviewHistoryDefinitionById.
class const GetScopeAccessReviewHistoryDefinitionByIdResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Date time when history definition was created
  final String? createdDateTime,

  /// Collection of review decisions which the history data should be filtered on. For example if Approve and Deny are supplied the data will only contain review results in which the decision maker approved or denied a review request.
  final List<String>? decisions,

  /// The display name for the history definition.
  final String? displayName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Set of access review history instances for this history definition.
  final List<AccessReviewHistoryInstanceResponse>? instances,

  /// The interval for recurrence. For a quarterly review, the interval is 3 for type : absoluteMonthly.
  final int? interval,

  /// The name of the resource
  final String? name,

  /// The identity id
  final String? principalId,

  /// The identity display name
  final String? principalName,

  /// The identity type : user/servicePrincipal
  final String? principalType,

  /// Access Review History Definition recurrence settings.
  final AccessReviewRecurrenceRangeResponse? range,

  /// Date time used when selecting review data, all reviews included in data end on or before this date. For use only with one-time/non-recurring reports.
  final String? reviewHistoryPeriodEndDateTime,

  /// Date time used when selecting review data, all reviews included in data start on or after this date. For use only with one-time/non-recurring reports.
  final String? reviewHistoryPeriodStartDateTime,

  /// A collection of scopes used when selecting review history data
  final List<AccessReviewScopeResponse>? scopes,

  /// This read-only field specifies the of the requested review history data. This is either requested, in-progress, done or error.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The user principal name(if valid)
  final String? userPrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdDateTime': ?createdDateTime,
      'decisions': ?decisions,
      'displayName': ?displayName,
      'id': ?id,
      'instances': ?switch (instances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AccessReviewHistoryInstanceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'interval': ?interval,
      'name': ?name,
      'principalId': ?principalId,
      'principalName': ?principalName,
      'principalType': ?principalType,
      'range': ?range?.toMap(),
      'reviewHistoryPeriodEndDateTime': ?reviewHistoryPeriodEndDateTime,
      'reviewHistoryPeriodStartDateTime': ?reviewHistoryPeriodStartDateTime,
      'scopes': ?switch (scopes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AccessReviewScopeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'userPrincipalName': ?userPrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDateTime: pulumi.decodeOptional(
        map['createdDateTime'],
        pulumi.decodeString,
      ),
      decisions: pulumi.decodeOptional(
        map['decisions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessReviewHistoryInstanceResponse.fromMap,
        ),
      ),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalName: pulumi.decodeOptional(
        map['principalName'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptional(
        map['principalType'],
        pulumi.decodeString,
      ),
      range: pulumi.decodeNullableObject(
        map['range'],
        AccessReviewRecurrenceRangeResponse.fromMap,
      ),
      reviewHistoryPeriodEndDateTime: pulumi.decodeOptional(
        map['reviewHistoryPeriodEndDateTime'],
        pulumi.decodeString,
      ),
      reviewHistoryPeriodStartDateTime: pulumi.decodeOptional(
        map['reviewHistoryPeriodStartDateTime'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) =>
            pulumi.decodeObjectList(value, AccessReviewScopeResponse.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userPrincipalName: pulumi.decodeOptional(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}
