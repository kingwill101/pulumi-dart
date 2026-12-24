// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_group_profile_stub.dart';
import 'elastic_profile.dart';
import 'ngroup_identity.dart';
import 'placement_profile.dart';
import 'update_profile.dart';

/// {@template pulumi_containerinstance_ngroup_args_doc}
/// The set of arguments for NGroup.
/// {@endtemplate}
/// {@macro pulumi_containerinstance_ngroup_args_doc}
class const NGroupArgs({
  /// The Container Group Profiles that could be used in the NGroups resource.
  final pulumi.Input<List<ContainerGroupProfileStub>?>? containerGroupProfiles,

  /// The elastic profile.
  final pulumi.Input<ElasticProfile?>? elasticProfile,

  /// The identity of the NGroup, if configured.
  final pulumi.Input<NGroupIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The NGroups name.
  final pulumi.Input<String?>? ngroupsName,

  /// Provides options w.r.t allocation and management w.r.t certain placement policies. These utilize capabilities provided by the underlying Azure infrastructure. They are typically used for high availability scenarios. E.g., distributing CGs across fault domains.
  final pulumi.Input<PlacementProfile?>? placementProfile,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Used by the customer to specify the way to update the Container Groups in NGroup.
  final pulumi.Input<UpdateProfile?>? updateProfile,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerGroupProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerGroupProfileStub>,
            List<Map<String, dynamic>>
          >(
            containerGroupProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerGroupProfileStub,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'elasticProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticProfile,
            Map<String, dynamic>
          >(elasticProfile, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            NGroupIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'ngroupsName': ?ngroupsName,
      'placementProfile':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementProfile,
            Map<String, dynamic>
          >(placementProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'updateProfile':
          ?pulumi.Input.mapOptionalInputValue<
            UpdateProfile,
            Map<String, dynamic>
          >(updateProfile, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerGroupProfiles: pulumi.decodeOptionalInput(
        map['containerGroupProfiles'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerGroupProfileStub.fromMap),
      ),
      elasticProfile: pulumi.decodeOptionalObjectInput(
        map['elasticProfile'],
        ElasticProfile.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        NGroupIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      ngroupsName: pulumi.decodeOptionalInput(
        map['ngroupsName'],
        pulumi.decodeString,
      ),
      placementProfile: pulumi.decodeOptionalObjectInput(
        map['placementProfile'],
        PlacementProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateProfile: pulumi.decodeOptionalObjectInput(
        map['updateProfile'],
        UpdateProfile.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
