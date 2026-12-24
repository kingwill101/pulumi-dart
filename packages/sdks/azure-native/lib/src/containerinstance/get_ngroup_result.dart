// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_group_profile_stub_response.dart';
import 'elastic_profile_response.dart';
import 'ngroup_identity_response.dart';
import 'placement_profile_response.dart';
import 'system_data_response.dart';
import 'update_profile_response.dart';

/// Result data returned by getNGroup.
class const GetNGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Container Group Profiles that could be used in the NGroups resource.
  final List<ContainerGroupProfileStubResponse>? containerGroupProfiles,

  /// The elastic profile.
  final ElasticProfileResponse? elasticProfile,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The identity of the NGroup, if configured.
  final NGroupIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provides options w.r.t allocation and management w.r.t certain placement policies. These utilize capabilities provided by the underlying Azure infrastructure. They are typically used for high availability scenarios. E.g., distributing CGs across fault domains.
  final PlacementProfileResponse? placementProfile,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Used by the customer to specify the way to update the Container Groups in NGroup.
  final UpdateProfileResponse? updateProfile,

  /// The availability zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'containerGroupProfiles': ?switch (containerGroupProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ContainerGroupProfileStubResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'elasticProfile': ?elasticProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'placementProfile': ?placementProfile?.toMap(),
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'updateProfile': ?updateProfile?.toMap(),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerGroupProfiles: pulumi.decodeOptional(
        map['containerGroupProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerGroupProfileStubResponse.fromMap,
        ),
      ),
      elasticProfile: pulumi.decodeNullableObject(
        map['elasticProfile'],
        ElasticProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        NGroupIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      placementProfile: pulumi.decodeNullableObject(
        map['placementProfile'],
        PlacementProfileResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateProfile: pulumi.decodeNullableObject(
        map['updateProfile'],
        UpdateProfileResponse.fromMap,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
