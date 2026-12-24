// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_capacity_providers_default_capacity_provider_strategy.dart';

/// {@template pulumi_ecs_cluster_capacity_providers_cluster_capacity_providers_args_doc}
/// The set of arguments for ClusterCapacityProviders.
/// {@endtemplate}
/// {@macro pulumi_ecs_cluster_capacity_providers_cluster_capacity_providers_args_doc}
class const ClusterCapacityProvidersArgs({
  /// Set of names of one or more capacity providers to associate with the cluster. Valid values also include `FARGATE` and `FARGATE_SPOT`.
  final pulumi.Input<List<String>?>? capacityProviders,

  /// Name of the ECS cluster to manage capacity providers for.
  required final pulumi.Input<String> clusterName,

  /// Set of capacity provider strategies to use by default for the cluster. Detailed below.
  final pulumi.Input<
    List<ClusterCapacityProvidersDefaultCapacityProviderStrategy>?
  >?
  defaultCapacityProviderStrategies,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProviders': ?capacityProviders,
      'clusterName': clusterName,
      'defaultCapacityProviderStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterCapacityProvidersDefaultCapacityProviderStrategy>,
            List<Map<String, dynamic>>
          >(
            defaultCapacityProviderStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterCapacityProvidersDefaultCapacityProviderStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityProviders: pulumi.decodeOptionalInput(
        map['capacityProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      defaultCapacityProviderStrategies: pulumi.decodeOptionalInput(
        map['defaultCapacityProviderStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterCapacityProvidersDefaultCapacityProviderStrategy.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
