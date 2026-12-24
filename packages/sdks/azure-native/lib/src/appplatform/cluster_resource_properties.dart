// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_resource.dart';
import 'network_profile.dart';
import 'service_vnet_addons.dart';
import 'weekly_maintenance_schedule_configuration.dart';

/// Service properties payload
class ClusterResourceProperties {
  /// The name of the resource group that contains the infrastructure resources
  final pulumi.Input<String?>? infraResourceGroup;

  /// Additional Service settings for planned maintenance
  final pulumi.Input<WeeklyMaintenanceScheduleConfiguration?>?
  maintenanceScheduleConfiguration;

  /// The resource Id of the Managed Environment that the Spring Apps instance builds on
  final pulumi.Input<String?>? managedEnvironmentId;

  /// Purchasing 3rd party product of the Service resource.
  final pulumi.Input<MarketplaceResource?>? marketplaceResource;

  /// Network profile of the Service
  final pulumi.Input<NetworkProfile?>? networkProfile;

  /// Additional Service settings in vnet injection instance
  final pulumi.Input<ServiceVNetAddons?>? vnetAddons;
  final pulumi.Input<bool?>? zoneRedundant;

  /// Creates a new [ClusterResourceProperties].
  /// [infraResourceGroup] The name of the resource group that contains the infrastructure resources
  /// [maintenanceScheduleConfiguration] Additional Service settings for planned maintenance
  /// [managedEnvironmentId] The resource Id of the Managed Environment that the Spring Apps instance builds on
  /// [marketplaceResource] Purchasing 3rd party product of the Service resource.
  /// [networkProfile] Network profile of the Service
  /// [vnetAddons] Additional Service settings in vnet injection instance
  /// [zoneRedundant] Optional.
  new({
    this.infraResourceGroup,
    this.maintenanceScheduleConfiguration,
    this.managedEnvironmentId,
    this.marketplaceResource,
    this.networkProfile,
    this.vnetAddons,
    pulumi.Input<bool?>? zoneRedundant,
  }) : zoneRedundant = zoneRedundant ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infraResourceGroup': ?infraResourceGroup,
      'maintenanceScheduleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklyMaintenanceScheduleConfiguration,
            Map<String, dynamic>
          >(maintenanceScheduleConfiguration, (value) => value.toMap()),
      'managedEnvironmentId': ?managedEnvironmentId,
      'marketplaceResource':
          ?pulumi.Input.mapOptionalInputValue<
            MarketplaceResource,
            Map<String, dynamic>
          >(marketplaceResource, (value) => value.toMap()),
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'vnetAddons':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceVNetAddons,
            Map<String, dynamic>
          >(vnetAddons, (value) => value.toMap()),
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infraResourceGroup: pulumi.decodeOptionalInput(
        map['infraResourceGroup'],
        pulumi.decodeString,
      ),
      maintenanceScheduleConfiguration: pulumi.decodeOptionalObjectInput(
        map['maintenanceScheduleConfiguration'],
        WeeklyMaintenanceScheduleConfiguration.fromMap,
      ),
      managedEnvironmentId: pulumi.decodeOptionalInput(
        map['managedEnvironmentId'],
        pulumi.decodeString,
      ),
      marketplaceResource: pulumi.decodeOptionalObjectInput(
        map['marketplaceResource'],
        MarketplaceResource.fromMap,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      vnetAddons: pulumi.decodeOptionalObjectInput(
        map['vnetAddons'],
        ServiceVNetAddons.fromMap,
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
