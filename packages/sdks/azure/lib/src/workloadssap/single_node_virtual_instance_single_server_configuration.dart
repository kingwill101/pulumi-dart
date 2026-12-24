// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'single_node_virtual_instance_single_server_configuration_disk_volume_configuration.dart';
import 'single_node_virtual_instance_single_server_configuration_virtual_machine_configuration.dart';
import 'single_node_virtual_instance_single_server_configuration_virtual_machine_resource_names.dart';

class const SingleNodeVirtualInstanceSingleServerConfiguration({
  /// The name of the application Resource Group where SAP system resources will be deployed. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** While creating an SAP Single Node Virtual Instance, the service will provision the extra SAP systems/components in the `appResourceGroupName` that are not defined in the HCL Configuration. At this time, if the `appResourceGroupName` is different from the Resource Group where SAP Single Node Virtual Instance exists, you can set `preventDeletionIfContainsResources` to `false` to delete all resources defined in the HCL Configuration and the resources created in the `appResourceGroupName` with `terraform destroy`. However, if the `appResourceGroupName` is the same with the Resource Group where SAP Single Node Virtual Instance exists, some resources, such as the subnet defined in the HCL Configuration, cannot be deleted with `terraform destroy` since the resources defined in the HCL Configuration are being referenced by the SAP system/component. In this case, you have to manually delete the SAP system/component before deleting the resources in the HCL Configuration.
  required final pulumi.Input<String> appResourceGroupName,

  /// The supported SAP database type. Possible values are `DB2` and `HANA`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseType,

  /// One or more `diskVolumeConfiguration` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    List<
      SingleNodeVirtualInstanceSingleServerConfigurationDiskVolumeConfiguration
    >?
  >?
  diskVolumeConfigurations,

  /// Specifies whether a secondary IP address should be added to the network interface on all VMs of the SAP system being deployed. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? secondaryIpEnabled,

  /// The resource ID of the Subnet for the SAP Single Node Virtual Instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,

  /// A `virtualMachineConfiguration` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfiguration
  >
  virtualMachineConfiguration,

  /// A `virtualMachineResourceNames` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineResourceNames?
  >?
  virtualMachineResourceNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appResourceGroupName': appResourceGroupName,
      'databaseType': ?databaseType,
      'diskVolumeConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SingleNodeVirtualInstanceSingleServerConfigurationDiskVolumeConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            diskVolumeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  SingleNodeVirtualInstanceSingleServerConfigurationDiskVolumeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondaryIpEnabled': ?secondaryIpEnabled,
      'subnetId': subnetId,
      'virtualMachineConfiguration':
          pulumi.Input.mapInputValue<
            SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfiguration,
            Map<String, dynamic>
          >(virtualMachineConfiguration, (value) => value.toMap()),
      'virtualMachineResourceNames':
          ?pulumi.Input.mapOptionalInputValue<
            SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineResourceNames,
            Map<String, dynamic>
          >(virtualMachineResourceNames, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appResourceGroupName: pulumi.decodeInput(
        map['appResourceGroupName'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      diskVolumeConfigurations: pulumi.decodeOptionalInput(
        map['diskVolumeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          SingleNodeVirtualInstanceSingleServerConfigurationDiskVolumeConfiguration
              .fromMap,
        ),
      ),
      secondaryIpEnabled: pulumi.decodeOptionalInput(
        map['secondaryIpEnabled'],
        pulumi.decodeBool,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualMachineConfiguration: pulumi.decodeObjectInput(
        map['virtualMachineConfiguration'],
        SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfiguration
            .fromMap,
      ),
      virtualMachineResourceNames: pulumi.decodeOptionalObjectInput(
        map['virtualMachineResourceNames'],
        SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineResourceNames
            .fromMap,
      ),
    );
  }
}
