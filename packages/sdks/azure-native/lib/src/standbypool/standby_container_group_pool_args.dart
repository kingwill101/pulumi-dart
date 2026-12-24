// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_group_properties.dart';
import 'standby_container_group_pool_elasticity_profile.dart';

/// {@template pulumi_standbypool_standby_container_group_pool_args_doc}
/// The set of arguments for StandbyContainerGroupPool.
/// {@endtemplate}
/// {@macro pulumi_standbypool_standby_container_group_pool_args_doc}
class const StandbyContainerGroupPoolArgs({
  /// Specifies container group properties of standby container group pools.
  required final pulumi.Input<ContainerGroupProperties>
  containerGroupProperties,

  /// Specifies elasticity profile of standby container group pools.
  required final pulumi.Input<StandbyContainerGroupPoolElasticityProfile>
  elasticityProfile,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the standby container group pool
  final pulumi.Input<String?>? standbyContainerGroupPoolName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerGroupProperties':
          pulumi.Input.mapInputValue<
            ContainerGroupProperties,
            Map<String, dynamic>
          >(containerGroupProperties, (value) => value.toMap()),
      'elasticityProfile':
          pulumi.Input.mapInputValue<
            StandbyContainerGroupPoolElasticityProfile,
            Map<String, dynamic>
          >(elasticityProfile, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'standbyContainerGroupPoolName': ?standbyContainerGroupPoolName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerGroupProperties: pulumi.decodeObjectInput(
        map['containerGroupProperties'],
        ContainerGroupProperties.fromMap,
      ),
      elasticityProfile: pulumi.decodeObjectInput(
        map['elasticityProfile'],
        StandbyContainerGroupPoolElasticityProfile.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      standbyContainerGroupPoolName: pulumi.decodeOptionalInput(
        map['standbyContainerGroupPoolName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
