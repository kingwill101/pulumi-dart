// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_locations_profile_response.dart';
import 'compute_profile_response.dart';
import 'managed_service_identity_response.dart';
import 'plan_response.dart';
import 'regular_priority_profile_response.dart';
import 'spot_priority_profile_response.dart';
import 'system_data_response.dart';
import 'vm_size_profile_response.dart';
import 'vmattributes_response.dart';

/// Result data returned by getFleet.
class const GetFleetResult({
  /// Represents the configuration for additional locations where Fleet resources may be deployed.
  final AdditionalLocationsProfileResponse? additionalLocationsProfile,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Compute Profile to use for running user's workloads.
  final ComputeProfileResponse? computeProfile,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Details of the resource plan.
  final PlanResponse? plan,

  /// The status of the last operation.
  final String? provisioningState,

  /// Configuration Options for Regular instances in Compute Fleet.
  final RegularPriorityProfileResponse? regularPriorityProfile,

  /// Configuration Options for Spot instances in Compute Fleet.
  final SpotPriorityProfileResponse? spotPriorityProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Specifies the time at which the Compute Fleet is created.
  final String? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Specifies the ID which uniquely identifies a Compute Fleet.
  final String? uniqueId,

  /// Attribute based Fleet.
  final VMAttributesResponse? vmAttributes,

  /// List of VM sizes supported for Compute Fleet
  final List<VmSizeProfileResponse>? vmSizesProfile,

  /// Zones in which the Compute Fleet is available
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocationsProfile': ?additionalLocationsProfile?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'computeProfile': ?computeProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'plan': ?plan?.toMap(),
      'provisioningState': ?provisioningState,
      'regularPriorityProfile': ?regularPriorityProfile?.toMap(),
      'spotPriorityProfile': ?spotPriorityProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeCreated': ?timeCreated,
      'type': ?type,
      'uniqueId': ?uniqueId,
      'vmAttributes': ?vmAttributes?.toMap(),
      'vmSizesProfile': ?switch (vmSizesProfile) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VmSizeProfileResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLocationsProfile: pulumi.decodeNullableObject(
        map['additionalLocationsProfile'],
        AdditionalLocationsProfileResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      computeProfile: pulumi.decodeNullableObject(
        map['computeProfile'],
        ComputeProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      regularPriorityProfile: pulumi.decodeNullableObject(
        map['regularPriorityProfile'],
        RegularPriorityProfileResponse.fromMap,
      ),
      spotPriorityProfile: pulumi.decodeNullableObject(
        map['spotPriorityProfile'],
        SpotPriorityProfileResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
      vmAttributes: pulumi.decodeNullableObject(
        map['vmAttributes'],
        VMAttributesResponse.fromMap,
      ),
      vmSizesProfile: pulumi.decodeOptional(
        map['vmSizesProfile'],
        (value) =>
            pulumi.decodeObjectList(value, VmSizeProfileResponse.fromMap),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
