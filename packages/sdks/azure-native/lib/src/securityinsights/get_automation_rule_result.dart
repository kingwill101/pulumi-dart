// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_triggering_logic_response.dart';
import 'client_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAutomationRule.
class const GetAutomationRuleResult({
  /// The actions to execute when the automation rule is triggered.
  final List<dynamic>? actions,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Information on the client (user or application) that made some action
  final ClientInfoResponse? createdBy,

  /// The time the automation rule was created.
  final String? createdTimeUtc,

  /// The display name of the automation rule.
  final String? displayName,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Information on the client (user or application) that made some action
  final ClientInfoResponse? lastModifiedBy,

  /// The last time the automation rule was updated.
  final String? lastModifiedTimeUtc,

  /// The name of the resource
  final String? name,

  /// The order of execution of the automation rule.
  final int? order,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Describes automation rule triggering logic.
  final AutomationRuleTriggeringLogicResponse? triggeringLogic,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'azureApiVersion': ?azureApiVersion,
      'createdBy': ?createdBy?.toMap(),
      'createdTimeUtc': ?createdTimeUtc,
      'displayName': ?displayName,
      'etag': ?etag,
      'id': ?id,
      'lastModifiedBy': ?lastModifiedBy?.toMap(),
      'lastModifiedTimeUtc': ?lastModifiedTimeUtc,
      'name': ?name,
      'order': ?order,
      'systemData': ?systemData?.toMap(),
      'triggeringLogic': ?triggeringLogic?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeNullableObject(
        map['createdBy'],
        ClientInfoResponse.fromMap,
      ),
      createdTimeUtc: pulumi.decodeOptional(
        map['createdTimeUtc'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedBy: pulumi.decodeNullableObject(
        map['lastModifiedBy'],
        ClientInfoResponse.fromMap,
      ),
      lastModifiedTimeUtc: pulumi.decodeOptional(
        map['lastModifiedTimeUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeInt),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      triggeringLogic: pulumi.decodeNullableObject(
        map['triggeringLogic'],
        AutomationRuleTriggeringLogicResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
