// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fabric_agent_model_properties.dart';

/// {@template pulumi_datareplication_fabric_agent_args_doc}
/// The set of arguments for FabricAgent.
/// {@endtemplate}
/// {@macro pulumi_datareplication_fabric_agent_args_doc}
class const FabricAgentArgs({
  /// The fabric agent name.
  final pulumi.Input<String?>? fabricAgentName,

  /// The fabric name.
  required final pulumi.Input<String> fabricName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<FabricAgentModelProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricAgentName': ?fabricAgentName,
      'fabricName': fabricName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            FabricAgentModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricAgentName: pulumi.decodeOptionalInput(
        map['fabricAgentName'],
        pulumi.decodeString,
      ),
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        FabricAgentModelProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
