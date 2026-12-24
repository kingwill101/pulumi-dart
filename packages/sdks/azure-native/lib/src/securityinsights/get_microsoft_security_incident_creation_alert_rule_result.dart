// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getMicrosoftSecurityIncidentCreationAlertRule.
class const GetMicrosoftSecurityIncidentCreationAlertRuleResult({
  /// The Name of the alert rule template used to create this rule.
  final String? alertRuleTemplateName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The description of the alert rule.
  final String? description,

  /// The display name for alerts created by this alert rule.
  final String? displayName,

  /// the alerts' displayNames on which the cases will not be generated
  final List<String>? displayNamesExcludeFilter,

  /// the alerts' displayNames on which the cases will be generated
  final List<String>? displayNamesFilter,

  /// Determines whether this alert rule is enabled or disabled.
  final bool? enabled,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The kind of the alert rule
  /// Expected value is 'MicrosoftSecurityIncidentCreation'.
  final String? kind,

  /// The last time that this alert has been modified.
  final String? lastModifiedUtc,

  /// The name of the resource
  final String? name,

  /// The alerts' productName on which the cases will be generated
  final String? productFilter,

  /// the alerts' severities on which the cases will be generated
  final List<String>? severitiesFilter,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleTemplateName': ?alertRuleTemplateName,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'displayNamesExcludeFilter': ?displayNamesExcludeFilter,
      'displayNamesFilter': ?displayNamesFilter,
      'enabled': ?enabled,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'lastModifiedUtc': ?lastModifiedUtc,
      'name': ?name,
      'productFilter': ?productFilter,
      'severitiesFilter': ?severitiesFilter,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleTemplateName: pulumi.decodeOptional(
        map['alertRuleTemplateName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      displayNamesExcludeFilter: pulumi.decodeOptional(
        map['displayNamesExcludeFilter'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayNamesFilter: pulumi.decodeOptional(
        map['displayNamesFilter'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastModifiedUtc: pulumi.decodeOptional(
        map['lastModifiedUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      productFilter: pulumi.decodeOptional(
        map['productFilter'],
        pulumi.decodeString,
      ),
      severitiesFilter: pulumi.decodeOptional(
        map['severitiesFilter'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
