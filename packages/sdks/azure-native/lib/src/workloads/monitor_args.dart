// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_plan_configuration.dart';
import 'managed_resource_group_configuration.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_workloads_monitor_args_doc}
/// The set of arguments for Monitor.
/// {@endtemplate}
/// {@macro pulumi_workloads_monitor_args_doc}
class const MonitorArgs({
  /// The SAP monitor resources will be deployed in the SAP monitoring region. The subnet region should be same as the SAP monitoring region.
  final pulumi.Input<String?>? appLocation,

  /// App service plan configuration
  final pulumi.Input<AppServicePlanConfiguration?>? appServicePlanConfiguration,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The ARM ID of the Log Analytics Workspace that is used for SAP monitoring.
  final pulumi.Input<String?>? logAnalyticsWorkspaceArmId,

  /// Managed resource group configuration
  final pulumi.Input<ManagedResourceGroupConfiguration?>?
  managedResourceGroupConfiguration,

  /// Name of the SAP monitor resource.
  final pulumi.Input<String?>? monitorName,

  /// The subnet which the SAP monitor will be deployed in
  final pulumi.Input<String?>? monitorSubnet,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Sets the routing preference of the SAP monitor. By default only RFC1918 traffic is routed to the customer VNET.
  final pulumi.Input<dynamic>? routingPreference,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Sets the preference for zone redundancy on resources created for the SAP monitor. By default resources will be created which do not support zone redundancy.
  final pulumi.Input<String?>? zoneRedundancyPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': ?appLocation,
      'appServicePlanConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AppServicePlanConfiguration,
            Map<String, dynamic>
          >(appServicePlanConfiguration, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'logAnalyticsWorkspaceArmId': ?logAnalyticsWorkspaceArmId,
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedResourceGroupConfiguration,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'monitorName': ?monitorName,
      'monitorSubnet': ?monitorSubnet,
      'resourceGroupName': resourceGroupName,
      'routingPreference': ?routingPreference,
      'tags': ?tags,
      'zoneRedundancyPreference': ?zoneRedundancyPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeOptionalInput(
        map['appLocation'],
        pulumi.decodeString,
      ),
      appServicePlanConfiguration: pulumi.decodeOptionalObjectInput(
        map['appServicePlanConfiguration'],
        AppServicePlanConfiguration.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logAnalyticsWorkspaceArmId: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaceArmId'],
        pulumi.decodeString,
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfiguration.fromMap,
      ),
      monitorName: pulumi.decodeOptionalInput(
        map['monitorName'],
        pulumi.decodeString,
      ),
      monitorSubnet: pulumi.decodeOptionalInput(
        map['monitorSubnet'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingPreference: pulumi.decodeOptionalInput(
        map['routingPreference'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundancyPreference: pulumi.decodeOptionalInput(
        map['zoneRedundancyPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
