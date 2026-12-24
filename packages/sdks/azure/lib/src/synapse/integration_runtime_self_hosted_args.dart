// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_integration_runtime_self_hosted_integration_runtime_self_hosted_args_doc}
/// The set of arguments for IntegrationRuntimeSelfHosted.
/// {@endtemplate}
/// {@macro pulumi_synapse_integration_runtime_self_hosted_integration_runtime_self_hosted_args_doc}
class const IntegrationRuntimeSelfHostedArgs({
  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Synapse Self-hosted Integration Runtime. Changing this forces a new Synapse Self-hosted Integration Runtime to be created.
  final pulumi.Input<String?>? name,

  /// The Synapse Workspace ID in which to associate the Integration Runtime with. Changing this forces a new Synapse Self-hosted Integration Runtime to be created.
  required final pulumi.Input<String> synapseWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'synapseWorkspaceId': synapseWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      synapseWorkspaceId: pulumi.decodeInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
