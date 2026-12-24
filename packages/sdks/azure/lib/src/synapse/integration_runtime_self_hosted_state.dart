// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IntegrationRuntimeSelfHosted resources.
class const IntegrationRuntimeSelfHostedState({
  /// The primary integration runtime authentication key.
  final pulumi.Input<String?>? authorizationKeyPrimary,

  /// The secondary integration runtime authentication key.
  final pulumi.Input<String?>? authorizationKeySecondary,

  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Synapse Self-hosted Integration Runtime. Changing this forces a new Synapse Self-hosted Integration Runtime to be created.
  final pulumi.Input<String?>? name,

  /// The Synapse Workspace ID in which to associate the Integration Runtime with. Changing this forces a new Synapse Self-hosted Integration Runtime to be created.
  final pulumi.Input<String?>? synapseWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKeyPrimary': ?authorizationKeyPrimary,
      'authorizationKeySecondary': ?authorizationKeySecondary,
      'description': ?description,
      'name': ?name,
      'synapseWorkspaceId': ?synapseWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKeyPrimary: pulumi.decodeOptionalInput(
        map['authorizationKeyPrimary'],
        pulumi.decodeString,
      ),
      authorizationKeySecondary: pulumi.decodeOptionalInput(
        map['authorizationKeySecondary'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      synapseWorkspaceId: pulumi.decodeOptionalInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
