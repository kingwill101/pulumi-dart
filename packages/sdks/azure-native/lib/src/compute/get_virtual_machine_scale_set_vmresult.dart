// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_capabilities_response.dart';
import 'diagnostics_profile_response.dart';
import 'hardware_profile_response.dart';
import 'network_profile_response.dart';
import 'osprofile_response.dart';
import 'plan_response.dart';
import 'security_profile_response.dart';
import 'sku_response.dart';
import 'storage_profile_response.dart';
import 'sub_resource_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_extension_response.dart';
import 'virtual_machine_identity_response.dart';
import 'virtual_machine_scale_set_vminstance_view_response.dart';
import 'virtual_machine_scale_set_vmnetwork_profile_configuration_response.dart';
import 'virtual_machine_scale_set_vmprotection_policy_response.dart';

/// Result data returned by getVirtualMachineScaleSetVM.
class const GetVirtualMachineScaleSetVMResult({
  /// Specifies additional capabilities enabled or disabled on the virtual machine in the scale set. For instance: whether the virtual machine has the capability to support attaching managed data disks with UltraSSD_LRS storage account type.
  final AdditionalCapabilitiesResponse? additionalCapabilities,

  /// Specifies information about the availability set that the virtual machine should be assigned to. Virtual machines specified in the same availability set are allocated to different nodes to maximize availability. For more information about availability sets, see [Availability sets overview](https://docs.microsoft.com/azure/virtual-machines/availability-set-overview). For more information on Azure planned maintenance, see [Maintenance and updates for Virtual Machines in Azure](https://docs.microsoft.com/azure/virtual-machines/maintenance-and-updates). Currently, a VM can only be added to availability set at creation time. An existing VM cannot be added to an availability set.
  final SubResourceResponse? availabilitySet,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the boot diagnostic settings state. Minimum api-version: 2015-06-15.
  final DiagnosticsProfileResponse? diagnosticsProfile,

  /// Etag is property returned in Update/Get response of the VMSS VM, so that customer can supply it in the header to ensure optimistic updates.
  final String? etag,

  /// Specifies the hardware settings for the virtual machine.
  final HardwareProfileResponse? hardwareProfile,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the virtual machine, if configured.
  final VirtualMachineIdentityResponse? identity,

  /// The virtual machine instance ID.
  final String? instanceId,

  /// The virtual machine instance view.
  final VirtualMachineScaleSetVMInstanceViewResponse? instanceView,

  /// Specifies whether the latest model has been applied to the virtual machine.
  final bool? latestModelApplied,

  /// Specifies that the image or disk that is being used was licensed on-premises. &lt;br&gt;&lt;br&gt; Possible values for Windows Server operating system are: &lt;br&gt;&lt;br&gt; Windows_Client &lt;br&gt;&lt;br&gt; Windows_Server &lt;br&gt;&lt;br&gt; Possible values for Linux Server operating system are: &lt;br&gt;&lt;br&gt; RHEL_BYOS (for RHEL) &lt;br&gt;&lt;br&gt; SLES_BYOS (for SUSE) &lt;br&gt;&lt;br&gt; For more information, see [Azure Hybrid Use Benefit for Windows Server](https://docs.microsoft.com/azure/virtual-machines/windows/hybrid-use-benefit-licensing) &lt;br&gt;&lt;br&gt; [Azure Hybrid Use Benefit for Linux Server](https://docs.microsoft.com/azure/virtual-machines/linux/azure-hybrid-benefit-linux) &lt;br&gt;&lt;br&gt; Minimum api-version: 2015-06-15
  final String? licenseType,

  /// The geo-location where the resource lives
  final String? location,

  /// Specifies whether the model applied to the virtual machine is the model of the virtual machine scale set or the customized model for the virtual machine.
  final String? modelDefinitionApplied,

  /// The name of the resource
  final String? name,

  /// Specifies the network interfaces of the virtual machine.
  final NetworkProfileResponse? networkProfile,

  /// Specifies the network profile configuration of the virtual machine.
  final VirtualMachineScaleSetVMNetworkProfileConfigurationResponse?
  networkProfileConfiguration,

  /// Specifies the operating system settings for the virtual machine.
  final OSProfileResponse? osProfile,

  /// Specifies information about the marketplace image used to create the virtual machine. This element is only used for marketplace images. Before you can use a marketplace image from an API, you must enable the image for programmatic use.  In the Azure portal, find the marketplace image that you want to use and then click **Want to deploy programmatically, Get Started -&gt;**. Enter any required information and then click **Save**.
  final PlanResponse? plan,

  /// Specifies the protection policy of the virtual machine.
  final VirtualMachineScaleSetVMProtectionPolicyResponse? protectionPolicy,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// Specifies the resilient VM deletion status for the virtual machine.
  final String? resilientVMDeletionStatus,

  /// The virtual machine child extension resources.
  final List<VirtualMachineExtensionResponse>? resources,

  /// Specifies the Security related profile settings for the virtual machine.
  final SecurityProfileResponse? securityProfile,

  /// The virtual machine SKU.
  final SkuResponse? sku,

  /// Specifies the storage settings for the virtual machine disks.
  final StorageProfileResponse? storageProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Specifies the time at which the Virtual Machine resource was created. Minimum api-version: 2021-11-01.
  final String? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// UserData for the VM, which must be base-64 encoded. Customer should not pass any secrets in here. Minimum api-version: 2021-03-01
  final String? userData,

  /// Azure VM unique ID.
  final String? vmId,

  /// The virtual machine zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities': ?additionalCapabilities?.toMap(),
      'availabilitySet': ?availabilitySet?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'diagnosticsProfile': ?diagnosticsProfile?.toMap(),
      'etag': ?etag,
      'hardwareProfile': ?hardwareProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'instanceId': ?instanceId,
      'instanceView': ?instanceView?.toMap(),
      'latestModelApplied': ?latestModelApplied,
      'licenseType': ?licenseType,
      'location': ?location,
      'modelDefinitionApplied': ?modelDefinitionApplied,
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'networkProfileConfiguration': ?networkProfileConfiguration?.toMap(),
      'osProfile': ?osProfile?.toMap(),
      'plan': ?plan?.toMap(),
      'protectionPolicy': ?protectionPolicy?.toMap(),
      'provisioningState': ?provisioningState,
      'resilientVMDeletionStatus': ?resilientVMDeletionStatus,
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualMachineExtensionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'securityProfile': ?securityProfile?.toMap(),
      'sku': ?sku?.toMap(),
      'storageProfile': ?storageProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeCreated': ?timeCreated,
      'type': ?type,
      'userData': ?userData,
      'vmId': ?vmId,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeNullableObject(
        map['additionalCapabilities'],
        AdditionalCapabilitiesResponse.fromMap,
      ),
      availabilitySet: pulumi.decodeNullableObject(
        map['availabilitySet'],
        SubResourceResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      diagnosticsProfile: pulumi.decodeNullableObject(
        map['diagnosticsProfile'],
        DiagnosticsProfileResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hardwareProfile: pulumi.decodeNullableObject(
        map['hardwareProfile'],
        HardwareProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        VirtualMachineIdentityResponse.fromMap,
      ),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        VirtualMachineScaleSetVMInstanceViewResponse.fromMap,
      ),
      latestModelApplied: pulumi.decodeOptional(
        map['latestModelApplied'],
        pulumi.decodeBool,
      ),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      modelDefinitionApplied: pulumi.decodeOptional(
        map['modelDefinitionApplied'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      networkProfileConfiguration: pulumi.decodeNullableObject(
        map['networkProfileConfiguration'],
        VirtualMachineScaleSetVMNetworkProfileConfigurationResponse.fromMap,
      ),
      osProfile: pulumi.decodeNullableObject(
        map['osProfile'],
        OSProfileResponse.fromMap,
      ),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      protectionPolicy: pulumi.decodeNullableObject(
        map['protectionPolicy'],
        VirtualMachineScaleSetVMProtectionPolicyResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resilientVMDeletionStatus: pulumi.decodeOptional(
        map['resilientVMDeletionStatus'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineExtensionResponse.fromMap,
        ),
      ),
      securityProfile: pulumi.decodeNullableObject(
        map['securityProfile'],
        SecurityProfileResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      storageProfile: pulumi.decodeNullableObject(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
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
      userData: pulumi.decodeOptional(map['userData'], pulumi.decodeString),
      vmId: pulumi.decodeOptional(map['vmId'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
