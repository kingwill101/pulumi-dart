// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_three_tier_configuration_application_server_configuration.dart';
import 'three_tier_virtual_instance_three_tier_configuration_central_server_configuration.dart';
import 'three_tier_virtual_instance_three_tier_configuration_database_server_configuration.dart';
import 'three_tier_virtual_instance_three_tier_configuration_resource_names.dart';
import 'three_tier_virtual_instance_three_tier_configuration_transport_create_and_mount.dart';

class const ThreeTierVirtualInstanceThreeTierConfiguration({
  /// The name of the application Resource Group where SAP system resources will be deployed. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** While creating an SAP Three Tier Virtual Instance, the service will provision the extra SAP systems/components in the `appResourceGroupName` that are not defined in the HCL Configuration. At this time, if the `appResourceGroupName` is different from the Resource Group where SAP Three Tier Virtual Instance exists, you can set `preventDeletionIfContainsResources` to `false` to delete all resources defined in the HCL Configurations and the resources created in the `appResourceGroupName` with `terraform destroy`. However, if the `appResourceGroupName` is the same with the Resource Group where SAP Three Tier Virtual Instance exists, some resources, such as the subnet defined in the HCL Configuration, cannot be deleted with `terraform destroy` since the resources defined in the HCL Configuration are being referenced by the SAP system/component. In this case, you have to manually delete the SAP system/component before deleting the resources in the HCL Configuration.
  required final pulumi.Input<String> appResourceGroupName,

  /// An `applicationServerConfiguration` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfiguration
  >
  applicationServerConfiguration,

  /// A `centralServerConfiguration` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationCentralServerConfiguration
  >
  centralServerConfiguration,

  /// A `databaseServerConfiguration` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfiguration
  >
  databaseServerConfiguration,

  /// The high availability type for the three tier configuration. Possible values are `AvailabilitySet` and `AvailabilityZone`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? highAvailabilityType,

  /// A `resourceNames` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationResourceNames?
  >?
  resourceNames,

  /// Specifies whether a secondary IP address should be added to the network interface on all VMs of the SAP system being deployed. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? secondaryIpEnabled,

  /// A `transportCreateAndMount` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The file share configuration uses `skip` by default when `transportCreateAndMount` isn't set.
  ///
  /// &gt; **Note:** Due to [a bug in the Azure API](https://github.com/Azure/azure-rest-api-specs/issues/25209) where the Storage File Share Id is not defined correctly, it is not currently possible to support using Transport Mount.
  final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationTransportCreateAndMount?
  >?
  transportCreateAndMount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appResourceGroupName': appResourceGroupName,
      'applicationServerConfiguration':
          pulumi.Input.mapInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfiguration,
            Map<String, dynamic>
          >(applicationServerConfiguration, (value) => value.toMap()),
      'centralServerConfiguration':
          pulumi.Input.mapInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationCentralServerConfiguration,
            Map<String, dynamic>
          >(centralServerConfiguration, (value) => value.toMap()),
      'databaseServerConfiguration':
          pulumi.Input.mapInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfiguration,
            Map<String, dynamic>
          >(databaseServerConfiguration, (value) => value.toMap()),
      'highAvailabilityType': ?highAvailabilityType,
      'resourceNames':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationResourceNames,
            Map<String, dynamic>
          >(resourceNames, (value) => value.toMap()),
      'secondaryIpEnabled': ?secondaryIpEnabled,
      'transportCreateAndMount':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationTransportCreateAndMount,
            Map<String, dynamic>
          >(transportCreateAndMount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appResourceGroupName: pulumi.decodeInput(
        map['appResourceGroupName'],
        pulumi.decodeString,
      ),
      applicationServerConfiguration: pulumi.decodeObjectInput(
        map['applicationServerConfiguration'],
        ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfiguration
            .fromMap,
      ),
      centralServerConfiguration: pulumi.decodeObjectInput(
        map['centralServerConfiguration'],
        ThreeTierVirtualInstanceThreeTierConfigurationCentralServerConfiguration
            .fromMap,
      ),
      databaseServerConfiguration: pulumi.decodeObjectInput(
        map['databaseServerConfiguration'],
        ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfiguration
            .fromMap,
      ),
      highAvailabilityType: pulumi.decodeOptionalInput(
        map['highAvailabilityType'],
        pulumi.decodeString,
      ),
      resourceNames: pulumi.decodeOptionalObjectInput(
        map['resourceNames'],
        ThreeTierVirtualInstanceThreeTierConfigurationResourceNames.fromMap,
      ),
      secondaryIpEnabled: pulumi.decodeOptionalInput(
        map['secondaryIpEnabled'],
        pulumi.decodeBool,
      ),
      transportCreateAndMount: pulumi.decodeOptionalObjectInput(
        map['transportCreateAndMount'],
        ThreeTierVirtualInstanceThreeTierConfigurationTransportCreateAndMount
            .fromMap,
      ),
    );
  }
}
