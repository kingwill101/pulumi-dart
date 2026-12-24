// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'vmss_fabric_profile.dart';

/// {@template pulumi_devopsinfrastructure_pool_args_doc}
/// The set of arguments for Pool.
/// {@endtemplate}
/// {@macro pulumi_devopsinfrastructure_pool_args_doc}
class const PoolArgs({
  /// Defines how the machine will be handled once it executed a job.
  required final pulumi.Input<dynamic> agentProfile,

  /// The resource id of the DevCenter Project the pool belongs to.
  required final pulumi.Input<String> devCenterProjectResourceId,

  /// Defines the type of fabric the agent will run on.
  required final pulumi.Input<VmssFabricProfile> fabricProfile,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Defines how many resources can there be created at any given time.
  required final pulumi.Input<int> maximumConcurrency,

  /// Defines the organization in which the pool will be used.
  required final pulumi.Input<dynamic> organizationProfile,

  /// Name of the pool. It needs to be globally unique.
  final pulumi.Input<String?>? poolName,

  /// The status of the current operation.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProfile': agentProfile,
      'devCenterProjectResourceId': devCenterProjectResourceId,
      'fabricProfile':
          pulumi.Input.mapInputValue<VmssFabricProfile, Map<String, dynamic>>(
            fabricProfile,
            (value) => value.toMap(),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maximumConcurrency': maximumConcurrency,
      'organizationProfile': organizationProfile,
      'poolName': ?poolName,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProfile: pulumi.decodeInput(map['agentProfile'], (value) => value),
      devCenterProjectResourceId: pulumi.decodeInput(
        map['devCenterProjectResourceId'],
        pulumi.decodeString,
      ),
      fabricProfile: pulumi.decodeObjectInput(
        map['fabricProfile'],
        VmssFabricProfile.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumConcurrency: pulumi.decodeInput(
        map['maximumConcurrency'],
        pulumi.decodeInt,
      ),
      organizationProfile: pulumi.decodeInput(
        map['organizationProfile'],
        (value) => value,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
