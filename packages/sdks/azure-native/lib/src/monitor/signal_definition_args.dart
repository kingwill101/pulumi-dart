// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_signal_definition_args_doc}
/// The set of arguments for SignalDefinition.
/// {@endtemplate}
/// {@macro pulumi_monitor_signal_definition_args_doc}
class const SignalDefinitionArgs({
  /// The name of the Azure Monitor Workspace. The name is case insensitive
  required final pulumi.Input<String> azureMonitorWorkspaceName,

  /// Name of health model resource
  required final pulumi.Input<String> healthModelName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the signal definition. Must be unique within a health model.
  final pulumi.Input<String?>? signalDefinitionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceName': azureMonitorWorkspaceName,
      'healthModelName': healthModelName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'signalDefinitionName': ?signalDefinitionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceName: pulumi.decodeInput(
        map['azureMonitorWorkspaceName'],
        pulumi.decodeString,
      ),
      healthModelName: pulumi.decodeInput(
        map['healthModelName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      signalDefinitionName: pulumi.decodeOptionalInput(
        map['signalDefinitionName'],
        pulumi.decodeString,
      ),
    );
  }
}
