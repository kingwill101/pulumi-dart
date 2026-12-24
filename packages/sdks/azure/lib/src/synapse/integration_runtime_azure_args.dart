// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_integration_runtime_azure_integration_runtime_azure_args_doc}
/// The set of arguments for IntegrationRuntimeAzure.
/// {@endtemplate}
/// {@macro pulumi_synapse_integration_runtime_azure_integration_runtime_azure_args_doc}
class const IntegrationRuntimeAzureArgs({
  /// Compute type of the cluster which will execute data flow job. Valid values are `General`, `ComputeOptimized` and `MemoryOptimized`. Defaults to `General`.
  final pulumi.Input<String?>? computeType,

  /// Core count of the cluster which will execute data flow job. Valid values are `8`, `16`, `32`, `48`, `80`, `144` and `272`. Defaults to `8`.
  final pulumi.Input<int?>? coreCount,

  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// The Azure Region where the Synapse Azure Integration Runtime should exist. Use `AutoResolve` to create an auto-resolve integration runtime. Changing this forces a new Synapse Azure Integration Runtime to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Synapse Azure Integration Runtime. Changing this forces a new Synapse Azure Integration Runtime to be created.
  final pulumi.Input<String?>? name,

  /// The Synapse Workspace ID in which to associate the Integration Runtime with. Changing this forces a new Synapse Azure Integration Runtime to be created.
  required final pulumi.Input<String> synapseWorkspaceId,

  /// Time to live (in minutes) setting of the cluster which will execute data flow job. Defaults to `0`.
  final pulumi.Input<int?>? timeToLiveMin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeType': ?computeType,
      'coreCount': ?coreCount,
      'description': ?description,
      'location': ?location,
      'name': ?name,
      'synapseWorkspaceId': synapseWorkspaceId,
      'timeToLiveMin': ?timeToLiveMin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeType: pulumi.decodeOptionalInput(
        map['computeType'],
        pulumi.decodeString,
      ),
      coreCount: pulumi.decodeOptionalInput(map['coreCount'], pulumi.decodeInt),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      synapseWorkspaceId: pulumi.decodeInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
      timeToLiveMin: pulumi.decodeOptionalInput(
        map['timeToLiveMin'],
        pulumi.decodeInt,
      ),
    );
  }
}
