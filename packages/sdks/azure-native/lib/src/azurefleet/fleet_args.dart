// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_locations_profile.dart';
import 'compute_profile.dart';
import 'managed_service_identity.dart';
import 'plan.dart';
import 'regular_priority_profile.dart';
import 'spot_priority_profile.dart';
import 'vm_size_profile.dart';
import 'vmattributes.dart';

/// {@template pulumi_azurefleet_fleet_args_doc}
/// The set of arguments for Fleet.
/// {@endtemplate}
/// {@macro pulumi_azurefleet_fleet_args_doc}
class const FleetArgs({
  /// Represents the configuration for additional locations where Fleet resources may be deployed.
  final pulumi.Input<AdditionalLocationsProfile?>? additionalLocationsProfile,

  /// Compute Profile to use for running user's workloads.
  required final pulumi.Input<ComputeProfile> computeProfile,

  /// The name of the Compute Fleet
  final pulumi.Input<String?>? fleetName,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Details of the resource plan.
  final pulumi.Input<Plan?>? plan,

  /// Configuration Options for Regular instances in Compute Fleet.
  final pulumi.Input<RegularPriorityProfile?>? regularPriorityProfile,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Configuration Options for Spot instances in Compute Fleet.
  final pulumi.Input<SpotPriorityProfile?>? spotPriorityProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Attribute based Fleet.
  final pulumi.Input<VMAttributes?>? vmAttributes,

  /// List of VM sizes supported for Compute Fleet
  required final pulumi.Input<List<VmSizeProfile>> vmSizesProfile,

  /// Zones in which the Compute Fleet is available
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocationsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalLocationsProfile,
            Map<String, dynamic>
          >(additionalLocationsProfile, (value) => value.toMap()),
      'computeProfile':
          pulumi.Input.mapInputValue<ComputeProfile, Map<String, dynamic>>(
            computeProfile,
            (value) => value.toMap(),
          ),
      'fleetName': ?fleetName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'regularPriorityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            RegularPriorityProfile,
            Map<String, dynamic>
          >(regularPriorityProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'spotPriorityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SpotPriorityProfile,
            Map<String, dynamic>
          >(spotPriorityProfile, (value) => value.toMap()),
      'tags': ?tags,
      'vmAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributes,
            Map<String, dynamic>
          >(vmAttributes, (value) => value.toMap()),
      'vmSizesProfile':
          pulumi.Input.mapInputValue<
            List<VmSizeProfile>,
            List<Map<String, dynamic>>
          >(
            vmSizesProfile,
            (value) =>
                pulumi.Input.encodeList<VmSizeProfile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLocationsProfile: pulumi.decodeOptionalObjectInput(
        map['additionalLocationsProfile'],
        AdditionalLocationsProfile.fromMap,
      ),
      computeProfile: pulumi.decodeObjectInput(
        map['computeProfile'],
        ComputeProfile.fromMap,
      ),
      fleetName: pulumi.decodeOptionalInput(
        map['fleetName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      regularPriorityProfile: pulumi.decodeOptionalObjectInput(
        map['regularPriorityProfile'],
        RegularPriorityProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spotPriorityProfile: pulumi.decodeOptionalObjectInput(
        map['spotPriorityProfile'],
        SpotPriorityProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vmAttributes: pulumi.decodeOptionalObjectInput(
        map['vmAttributes'],
        VMAttributes.fromMap,
      ),
      vmSizesProfile: pulumi.decodeInput(
        map['vmSizesProfile'],
        (value) => pulumi.decodeObjectList(value, VmSizeProfile.fromMap),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
