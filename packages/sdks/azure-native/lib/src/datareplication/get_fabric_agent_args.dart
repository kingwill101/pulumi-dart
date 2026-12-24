// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datareplication_get_fabric_agent_args_doc}
/// Arguments for getFabricAgent.
/// {@endtemplate}
/// {@macro pulumi_datareplication_get_fabric_agent_args_doc}
class const GetFabricAgentArgs({
  /// The fabric agent name.
  required final pulumi.Input<String> fabricAgentName,

  /// The fabric name.
  required final pulumi.Input<String> fabricName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricAgentName': fabricAgentName,
      'fabricName': fabricName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricAgentName: pulumi.decodeInput(
        map['fabricAgentName'],
        pulumi.decodeString,
      ),
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
