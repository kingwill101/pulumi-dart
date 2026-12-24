// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'suppression_alerts_scope_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAlertsSuppressionRule.
class const GetAlertsSuppressionRuleResult({
  /// Type of the alert to automatically suppress. For all alert types, use '*'
  final String? alertType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Any comment regarding the rule
  final String? comment,

  /// Expiration date of the rule, if value is not provided or provided as null there will no expiration at all
  final String? expirationDateUtc,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The last time this rule was modified
  final String? lastModifiedUtc,

  /// The name of the resource
  final String? name,

  /// The reason for dismissing the alert
  final String? reason,

  /// Possible states of the rule
  final String? state,

  /// The suppression conditions
  final SuppressionAlertsScopeResponse? suppressionAlertsScope,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertType': ?alertType,
      'azureApiVersion': ?azureApiVersion,
      'comment': ?comment,
      'expirationDateUtc': ?expirationDateUtc,
      'id': ?id,
      'lastModifiedUtc': ?lastModifiedUtc,
      'name': ?name,
      'reason': ?reason,
      'state': ?state,
      'suppressionAlertsScope': ?suppressionAlertsScope?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertType: pulumi.decodeOptional(map['alertType'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      expirationDateUtc: pulumi.decodeOptional(
        map['expirationDateUtc'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedUtc: pulumi.decodeOptional(
        map['lastModifiedUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reason: pulumi.decodeOptional(map['reason'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      suppressionAlertsScope: pulumi.decodeNullableObject(
        map['suppressionAlertsScope'],
        SuppressionAlertsScopeResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
