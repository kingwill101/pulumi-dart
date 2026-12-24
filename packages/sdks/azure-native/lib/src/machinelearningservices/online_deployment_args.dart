import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_online_deployment.dart';
import 'managed_online_deployment.dart';
import 'managed_service_identity.dart';
import 'sku.dart';

/// {@template pulumi_machinelearningservices_online_deployment_args_doc}
/// The set of arguments for OnlineDeployment.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_online_deployment_args_doc}
class const OnlineDeploymentArgs({
  /// Inference Endpoint Deployment name.
  final pulumi.Input<String?>? deploymentName,

  /// Online Endpoint name.
  required final pulumi.Input<String> endpointName,

  /// Managed service identity (system assigned and/or user assigned identities)
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Sku details required for ARM contract for Autoscaling.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<OnlineDeploymentArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<OnlineDeploymentArgsPropertiesUnion>(
        properties,
        OnlineDeploymentArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': ?deploymentName,
      'endpointName': endpointName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'endpointComputeType' wire property.
sealed class OnlineDeploymentArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OnlineDeploymentArgsPropertiesUnion item => item,
    KubernetesOnlineDeployment item =>
      OnlineDeploymentArgsPropertiesUnionAsKubernetesOnlineDeployment(item),
    ManagedOnlineDeployment item =>
      OnlineDeploymentArgsPropertiesUnionAsManagedOnlineDeployment(item),
    Map map => pulumi.decodeObject(
      map,
      OnlineDeploymentArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid OnlineDeploymentArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['endpointComputeType']) {
        'Kubernetes' =>
          OnlineDeploymentArgsPropertiesUnionAsKubernetesOnlineDeployment(
            KubernetesOnlineDeployment.fromMap(map),
          ),
        'Managed' =>
          OnlineDeploymentArgsPropertiesUnionAsManagedOnlineDeployment(
            ManagedOnlineDeployment.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown OnlineDeploymentArgsPropertiesUnion discriminator',
        ),
      };
}

final class const OnlineDeploymentArgsPropertiesUnionAsKubernetesOnlineDeployment(
  final KubernetesOnlineDeployment value,
) extends OnlineDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointComputeType': 'Kubernetes',
    ...value.toMap(),
  };
}

final class const OnlineDeploymentArgsPropertiesUnionAsManagedOnlineDeployment(
  final ManagedOnlineDeployment value,
) extends OnlineDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointComputeType': 'Managed',
    ...value.toMap(),
  };
}
