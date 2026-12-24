// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DataExportRule resources.
class const DataExportRuleState({
  /// The destination resource ID. It should be a storage account, an event hub namespace or an event hub. If the destination is an event hub namespace, an event hub would be created for each table automatically.
  final pulumi.Input<String?>? destinationResourceId,

  /// Is this Log Analytics Data Export Rule enabled? Possible values include `true` or `false`. Defaults to `false`.
  final pulumi.Input<bool?>? enabled,

  /// The ID of the created Data Export Rule.
  final pulumi.Input<String?>? exportRuleId,

  /// The name of the Log Analytics Data Export Rule. Changing this forces a new Log Analytics Data Export Rule to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Log Analytics Data Export should exist. Changing this forces a new Log Analytics Data Export Rule to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A list of table names to export to the destination resource, for example: `["Heartbeat", "SecurityEvent"]`.
  final pulumi.Input<List<String>?>? tableNames,

  /// The resource ID of the workspace. Changing this forces a new Log Analytics Data Export Rule to be created.
  final pulumi.Input<String?>? workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationResourceId': ?destinationResourceId,
      'enabled': ?enabled,
      'exportRuleId': ?exportRuleId,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tableNames': ?tableNames,
      'workspaceResourceId': ?workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationResourceId: pulumi.decodeOptionalInput(
        map['destinationResourceId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      exportRuleId: pulumi.decodeOptionalInput(
        map['exportRuleId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tableNames: pulumi.decodeOptionalInput(
        map['tableNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
