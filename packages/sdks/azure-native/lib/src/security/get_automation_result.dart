import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_action_event_hub_response.dart';
import 'automation_action_logic_app_response.dart';
import 'automation_action_workspace_response.dart';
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
  /// Typed view of [actions].
  List<GetAutomationResultActionsUnion>? get actionsValue =>
      pulumi.decodeOptional<List<GetAutomationResultActionsUnion>>(
        actions,
        (items) => pulumi.decodeList<GetAutomationResultActionsUnion>(
          items,
          GetAutomationResultActionsUnion.fromValue,
        ),
      );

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

/// Typed variants selected by the 'actionType' wire property.
sealed class GetAutomationResultActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetAutomationResultActionsUnion item => item,
    AutomationActionEventHubResponse item =>
      GetAutomationResultActionsUnionAsAutomationActionEventHubResponse(item),
    AutomationActionLogicAppResponse item =>
      GetAutomationResultActionsUnionAsAutomationActionLogicAppResponse(item),
    AutomationActionWorkspaceResponse item =>
      GetAutomationResultActionsUnionAsAutomationActionWorkspaceResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetAutomationResultActionsUnion.fromMap,
    ),
    _ => throw FormatException('Invalid GetAutomationResultActionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['actionType']) {
    'EventHub' =>
      GetAutomationResultActionsUnionAsAutomationActionEventHubResponse(
        AutomationActionEventHubResponse.fromMap(map),
      ),
    'LogicApp' =>
      GetAutomationResultActionsUnionAsAutomationActionLogicAppResponse(
        AutomationActionLogicAppResponse.fromMap(map),
      ),
    'Workspace' =>
      GetAutomationResultActionsUnionAsAutomationActionWorkspaceResponse(
        AutomationActionWorkspaceResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetAutomationResultActionsUnion discriminator',
    ),
  };
}

final class const GetAutomationResultActionsUnionAsAutomationActionEventHubResponse(
  final AutomationActionEventHubResponse value,
) extends GetAutomationResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'actionType': 'EventHub', ...value.toMap()};
}

final class const GetAutomationResultActionsUnionAsAutomationActionLogicAppResponse(
  final AutomationActionLogicAppResponse value,
) extends GetAutomationResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'actionType': 'LogicApp', ...value.toMap()};
}

final class const GetAutomationResultActionsUnionAsAutomationActionWorkspaceResponse(
  final AutomationActionWorkspaceResponse value,
) extends GetAutomationResultActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'actionType': 'Workspace', ...value.toMap()};
}
