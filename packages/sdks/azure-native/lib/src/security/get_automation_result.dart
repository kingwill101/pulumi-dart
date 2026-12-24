// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_scope_response.dart';
import 'automation_source_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAutomation.
class const GetAutomationResult({
  /// A collection of the actions which are triggered if all the configured rules evaluations, within at least one rule set, are true.
  final List<dynamic>? actions,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The security automation description.
  final String? description,

  /// Entity tag is used for comparing two or more entities from the same requested resource.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Indicates whether the security automation is enabled.
  final bool? isEnabled,

  /// Kind of the resource
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// A collection of scopes on which the security automations logic is applied. Supported scopes are the subscription itself or a resource group under that subscription. The automation will only apply on defined scopes.
  final List<AutomationScopeResponse>? scopes,

  /// A collection of the source event types which evaluate the security automation set of rules.
  final List<AutomationSourceResponse>? sources,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'etag': ?etag,
      'id': ?id,
      'isEnabled': ?isEnabled,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'scopes': ?switch (scopes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AutomationScopeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sources': ?switch (sources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AutomationSourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isEnabled: pulumi.decodeOptional(map['isEnabled'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationScopeResponse.fromMap),
      ),
      sources: pulumi.decodeOptional(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationSourceResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
