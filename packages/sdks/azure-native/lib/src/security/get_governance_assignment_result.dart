// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'governance_assignment_additional_data_response.dart';
import 'governance_email_notification_response.dart';
import 'remediation_eta_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGovernanceAssignment.
class const GetGovernanceAssignmentResult({
  /// The additional data for the governance assignment - e.g. links to ticket (optional), see example
  final GovernanceAssignmentAdditionalDataResponse? additionalData,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The email notifications settings for the governance rule, states whether to disable notifications for mangers and owners
  final GovernanceEmailNotificationResponse? governanceEmailNotification,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Defines whether there is a grace period on the governance assignment
  final bool? isGracePeriod,

  /// The name of the resource
  final String? name,

  /// The Owner for the governance assignment - e.g. user@contoso.com - see example
  final String? owner,

  /// The remediation due-date - after this date Secure Score will be affected (in case of  active grace-period)
  final String? remediationDueDate,

  /// The ETA (estimated time of arrival) for remediation (optional), see example
  final RemediationEtaResponse? remediationEta,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData': ?additionalData?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'governanceEmailNotification': ?governanceEmailNotification?.toMap(),
      'id': ?id,
      'isGracePeriod': ?isGracePeriod,
      'name': ?name,
      'owner': ?owner,
      'remediationDueDate': ?remediationDueDate,
      'remediationEta': ?remediationEta?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeNullableObject(
        map['additionalData'],
        GovernanceAssignmentAdditionalDataResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      governanceEmailNotification: pulumi.decodeNullableObject(
        map['governanceEmailNotification'],
        GovernanceEmailNotificationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isGracePeriod: pulumi.decodeOptional(
        map['isGracePeriod'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      remediationDueDate: pulumi.decodeOptional(
        map['remediationDueDate'],
        pulumi.decodeString,
      ),
      remediationEta: pulumi.decodeNullableObject(
        map['remediationEta'],
        RemediationEtaResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
