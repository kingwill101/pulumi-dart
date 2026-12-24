// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_self_hosted_rbac_authorization.dart';

/// {@template pulumi_datafactory_integration_runtime_self_hosted_integration_runtime_self_hosted_args_doc}
/// The set of arguments for IntegrationRuntimeSelfHosted.
/// {@endtemplate}
/// {@macro pulumi_datafactory_integration_runtime_self_hosted_integration_runtime_self_hosted_args_doc}
class const IntegrationRuntimeSelfHostedArgs({
  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Data Factory. Changing this forces a new Data Factory Self-hosted Integration Runtime to be created.
  final pulumi.Input<String?>? name,

  /// A `rbacAuthorization` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<IntegrationRuntimeSelfHostedRbacAuthorization>?>?
  rbacAuthorizations,

  /// Specifies whether enable interactive authoring function when your self-hosted integration runtime is unable to establish a connection with Azure Relay.
  final pulumi.Input<bool?>? selfContainedInteractiveAuthoringEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'name': ?name,
      'rbacAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<IntegrationRuntimeSelfHostedRbacAuthorization>,
            List<Map<String, dynamic>>
          >(
            rbacAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  IntegrationRuntimeSelfHostedRbacAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selfContainedInteractiveAuthoringEnabled':
          ?selfContainedInteractiveAuthoringEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rbacAuthorizations: pulumi.decodeOptionalInput(
        map['rbacAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationRuntimeSelfHostedRbacAuthorization.fromMap,
        ),
      ),
      selfContainedInteractiveAuthoringEnabled: pulumi.decodeOptionalInput(
        map['selfContainedInteractiveAuthoringEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
