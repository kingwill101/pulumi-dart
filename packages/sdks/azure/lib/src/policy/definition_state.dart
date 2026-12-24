// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Definition resources.
class const DefinitionState({
  /// The description of the policy definition.
  final pulumi.Input<String?>? description,

  /// The display name of the policy definition.
  final pulumi.Input<String?>? displayName,

  /// The id of the Management Group where this policy should be defined. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managementGroupId,

  /// The metadata for the policy definition. This is a JSON string representing additional metadata that should be stored with the policy definition.
  final pulumi.Input<String?>? metadata,

  /// The policy resource manager mode that allows you to specify which resource types will be evaluated. Possible values are `All`, `Indexed`, `Microsoft.ContainerService.Data`, `Microsoft.CustomerLockbox.Data`, `Microsoft.DataCatalog.Data`, `Microsoft.KeyVault.Data`, `Microsoft.Kubernetes.Data`, `Microsoft.MachineLearningServices.Data`, `Microsoft.Network.Data` and `Microsoft.Synapse.Data`.
  ///
  /// &gt; **Note:** Other resource provider modes only support built-in policy definitions but may later become available in custom definitions, these include; `Microsoft.ContainerService.Data`, `Microsoft.CustomerLockbox.Data`, `Microsoft.DataCatalog.Data`, `Microsoft.KeyVault.Data`, `Microsoft.Kubernetes.Data`, `Microsoft.MachineLearningServices.Data`, `Microsoft.Network.Data` and `Microsoft.Synapse.Data`. [See here](https://docs.microsoft.com/en-us/azure/governance/policy/concepts/definition-structure#resource-provider-modes) for more details.
  final pulumi.Input<String?>? mode,

  /// The name of the policy definition. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Parameters for the policy definition. This field is a JSON string that allows you to parameterize your policy definition. Reducing the number of parameters forces a new resource to be created.
  final pulumi.Input<String?>? parameters,

  /// The policy rule for the policy definition. This is a JSON string representing the rule that contains an if and a then block.
  final pulumi.Input<String?>? policyRule,

  /// The policy type. Possible values are `BuiltIn`, `Custom`, `NotSpecified` and `Static`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? policyType,

  /// A list of role definition id extracted from `policyRule` required for remediation.
  final pulumi.Input<List<String>?>? roleDefinitionIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'managementGroupId': ?managementGroupId,
      'metadata': ?metadata,
      'mode': ?mode,
      'name': ?name,
      'parameters': ?parameters,
      'policyRule': ?policyRule,
      'policyType': ?policyType,
      'roleDefinitionIds': ?roleDefinitionIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeOptionalInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
      policyRule: pulumi.decodeOptionalInput(
        map['policyRule'],
        pulumi.decodeString,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
      roleDefinitionIds: pulumi.decodeOptionalInput(
        map['roleDefinitionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
