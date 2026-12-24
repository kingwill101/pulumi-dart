// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_pool_scheduled_agent_updates.dart';

/// {@template pulumi_desktopvirtualization_host_pool_host_pool_args_doc}
/// The set of arguments for HostPool.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_host_pool_host_pool_args_doc}
class const HostPoolArgs({
  /// A valid custom RDP properties string for the Virtual Desktop Host Pool, available properties can be [found in this article](https://docs.microsoft.com/windows-server/remote/remote-desktop-services/clients/rdp-files).
  final pulumi.Input<String?>? customRdpProperties,

  /// A description for the Virtual Desktop Host Pool.
  final pulumi.Input<String?>? description,

  /// A friendly name for the Virtual Desktop Host Pool.
  final pulumi.Input<String?>? friendlyName,

  /// `BreadthFirst` load balancing distributes new user sessions across all available session hosts in the host pool. Possible values are `BreadthFirst`, `DepthFirst` and `Persistent`.
  /// `DepthFirst` load balancing distributes new user sessions to an available session host with the highest number of connections but has not reached its maximum session limit threshold.
  /// `Persistent` should be used if the host pool type is `Personal`
  required final pulumi.Input<String> loadBalancerType,

  /// The location/region where the Virtual Desktop Host Pool is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A valid integer value from 0 to 999999 for the maximum number of users that have concurrent sessions on a session host.
  /// Should only be set if the `type` of your Virtual Desktop Host Pool is `Pooled`.
  final pulumi.Input<int?>? maximumSessionsAllowed,

  /// The name of the Virtual Desktop Host Pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// `Automatic` assignment – The service will select an available host and assign it to an user. Possible values are `Automatic` and `Direct`. `Direct` Assignment – Admin selects a specific host to assign to an user. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `personalDesktopAssignmentType` is required if the `type` of your Virtual Desktop Host Pool is `Personal`
  final pulumi.Input<String?>? personalDesktopAssignmentType,

  /// Option to specify the preferred Application Group type for the Virtual Desktop Host Pool. Valid options are `None`, `Desktop` or `RailApplications`. Default is `Desktop`.
  final pulumi.Input<String?>? preferredAppGroupType,

  /// Whether public network access is allowed for the Virtual Desktop Host Pool. Possible values are `Enabled`, `Disabled`, `EnabledForClientsOnly` and `EnabledForSessionHostsOnly`. Defaults to `Enabled`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the resource group in which to create the Virtual Desktop Host Pool. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `scheduledAgentUpdates` block as defined below. This enables control of when Agent Updates will be applied to Session Hosts.
  final pulumi.Input<HostPoolScheduledAgentUpdates?>? scheduledAgentUpdates,

  /// Enables or disables the Start VM on Connection Feature. Defaults to `false`.
  final pulumi.Input<bool?>? startVmOnConnect,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the Virtual Desktop Host Pool. Valid options are `Personal` or `Pooled`. Changing the type forces a new resource to be created.
  required final pulumi.Input<String> type,

  /// Allows you to test service changes before they are deployed to production. Defaults to `false`.
  final pulumi.Input<bool?>? validateEnvironment,

  /// A VM template for session hosts configuration within hostpool. This is a JSON string.
  final pulumi.Input<String?>? vmTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRdpProperties': ?customRdpProperties,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'loadBalancerType': loadBalancerType,
      'location': ?location,
      'maximumSessionsAllowed': ?maximumSessionsAllowed,
      'name': ?name,
      'personalDesktopAssignmentType': ?personalDesktopAssignmentType,
      'preferredAppGroupType': ?preferredAppGroupType,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'scheduledAgentUpdates':
          ?pulumi.Input.mapOptionalInputValue<
            HostPoolScheduledAgentUpdates,
            Map<String, dynamic>
          >(scheduledAgentUpdates, (value) => value.toMap()),
      'startVmOnConnect': ?startVmOnConnect,
      'tags': ?tags,
      'type': type,
      'validateEnvironment': ?validateEnvironment,
      'vmTemplate': ?vmTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRdpProperties: pulumi.decodeOptionalInput(
        map['customRdpProperties'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      loadBalancerType: pulumi.decodeInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumSessionsAllowed: pulumi.decodeOptionalInput(
        map['maximumSessionsAllowed'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      personalDesktopAssignmentType: pulumi.decodeOptionalInput(
        map['personalDesktopAssignmentType'],
        pulumi.decodeString,
      ),
      preferredAppGroupType: pulumi.decodeOptionalInput(
        map['preferredAppGroupType'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduledAgentUpdates: pulumi.decodeOptionalObjectInput(
        map['scheduledAgentUpdates'],
        HostPoolScheduledAgentUpdates.fromMap,
      ),
      startVmOnConnect: pulumi.decodeOptionalInput(
        map['startVmOnConnect'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      validateEnvironment: pulumi.decodeOptionalInput(
        map['validateEnvironment'],
        pulumi.decodeBool,
      ),
      vmTemplate: pulumi.decodeOptionalInput(
        map['vmTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
