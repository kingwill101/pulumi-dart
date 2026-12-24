// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_self_hosted_rbac_authorization.dart';

/// Input properties used for looking up and filtering IntegrationRuntimeSelfHosted resources.
class const IntegrationRuntimeSelfHostedState({
  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  final pulumi.Input<String?>? dataFactoryId,

  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Data Factory. Changing this forces a new Data Factory Self-hosted Integration Runtime to be created.
  final pulumi.Input<String?>? name,

  /// The primary integration runtime authentication key.
  final pulumi.Input<String?>? primaryAuthorizationKey,

  /// A `rbacAuthorization` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<IntegrationRuntimeSelfHostedRbacAuthorization>?>?
  rbacAuthorizations,

  /// The secondary integration runtime authentication key.
  final pulumi.Input<String?>? secondaryAuthorizationKey,

  /// Specifies whether enable interactive authoring function when your self-hosted integration runtime is unable to establish a connection with Azure Relay.
  final pulumi.Input<bool?>? selfContainedInteractiveAuthoringEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFactoryId': ?dataFactoryId,
      'description': ?description,
      'name': ?name,
      'primaryAuthorizationKey': ?primaryAuthorizationKey,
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
      'secondaryAuthorizationKey': ?secondaryAuthorizationKey,
      'selfContainedInteractiveAuthoringEnabled':
          ?selfContainedInteractiveAuthoringEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFactoryId: pulumi.decodeOptionalInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryAuthorizationKey: pulumi.decodeOptionalInput(
        map['primaryAuthorizationKey'],
        pulumi.decodeString,
      ),
      rbacAuthorizations: pulumi.decodeOptionalInput(
        map['rbacAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationRuntimeSelfHostedRbacAuthorization.fromMap,
        ),
      ),
      secondaryAuthorizationKey: pulumi.decodeOptionalInput(
        map['secondaryAuthorizationKey'],
        pulumi.decodeString,
      ),
      selfContainedInteractiveAuthoringEnabled: pulumi.decodeOptionalInput(
        map['selfContainedInteractiveAuthoringEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
