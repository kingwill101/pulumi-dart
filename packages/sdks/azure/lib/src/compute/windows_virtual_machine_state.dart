// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_virtual_machine_additional_capabilities.dart';
import 'windows_virtual_machine_additional_unattend_content.dart';
import 'windows_virtual_machine_boot_diagnostics.dart';
import 'windows_virtual_machine_gallery_application.dart';
import 'windows_virtual_machine_identity.dart';
import 'windows_virtual_machine_os_disk.dart';
import 'windows_virtual_machine_os_image_notification.dart';
import 'windows_virtual_machine_plan.dart';
import 'windows_virtual_machine_secret.dart';
import 'windows_virtual_machine_source_image_reference.dart';
import 'windows_virtual_machine_termination_notification.dart';
import 'windows_virtual_machine_winrm_listener.dart';

/// Input properties used for looking up and filtering WindowsVirtualMachine resources.
class const WindowsVirtualMachineState({
  /// A `additionalCapabilities` block as defined below.
  final pulumi.Input<WindowsVirtualMachineAdditionalCapabilities?>?
  additionalCapabilities,

  /// One or more `additionalUnattendContent` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<WindowsVirtualMachineAdditionalUnattendContent>?>?
  additionalUnattendContents,

  /// The Password which should be used for the local-administrator on this Virtual Machine. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This is required unless using an existing OS Managed Disk by specifying `osManagedDiskId`.
  final pulumi.Input<String?>? adminPassword,

  /// The username of the local administrator used for the Virtual Machine. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This is required unless using an existing OS Managed Disk by specifying `osManagedDiskId`.
  final pulumi.Input<String?>? adminUsername,

  /// Should Extension Operations be allowed on this Virtual Machine? Defaults to `true`.
  final pulumi.Input<bool?>? allowExtensionOperations,

  /// Specifies if Automatic Updates are Enabled for the Windows Virtual Machine. Changing this forces a new resource to be created. Defaults to `true`.
  final pulumi.Input<bool?>? automaticUpdatesEnabled,

  /// Specifies the ID of the Availability Set in which the Virtual Machine should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? availabilitySetId,

  /// A `bootDiagnostics` block as defined below.
  final pulumi.Input<WindowsVirtualMachineBootDiagnostics?>? bootDiagnostics,

  /// Specifies whether to skip platform scheduled patching when a user schedule is associated with the VM. Defaults to `false`.
  ///
  /// &gt; **NOTE:** `bypassPlatformSafetyChecksOnUserScheduleEnabled` can only be set to `true` when `patchMode` is set to `AutomaticByPlatform`.
  final pulumi.Input<bool?>? bypassPlatformSafetyChecksOnUserScheduleEnabled,

  /// Specifies the ID of the Capacity Reservation Group which the Virtual Machine should be allocated to.
  ///
  /// &gt; **NOTE:** `capacityReservationGroupId` cannot be used with `availabilitySetId` or `proximityPlacementGroupId`
  final pulumi.Input<String?>? capacityReservationGroupId,

  /// Specifies the Hostname which should be used for this Virtual Machine. If unspecified this defaults to the value for the `name` field. If the value of the `name` field is not a valid `computerName`, then you must specify `computerName`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? computerName,

  /// The Base64-Encoded Custom Data which should be used for this Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? customData,

  /// The ID of a Dedicated Host Group that this Windows Virtual Machine should be run within. Conflicts with `dedicatedHostId`.
  final pulumi.Input<String?>? dedicatedHostGroupId,

  /// The ID of a Dedicated Host where this machine should be run on. Conflicts with `dedicatedHostGroupId`.
  final pulumi.Input<String?>? dedicatedHostId,

  /// Specifies the Disk Controller Type used for this Virtual Machine. Possible values are `SCSI` and `NVMe`.
  final pulumi.Input<String?>? diskControllerType,

  /// Specifies the Edge Zone within the Azure Region where this Windows Virtual Machine should exist. Changing this forces a new Windows Virtual Machine to be created.
  final pulumi.Input<String?>? edgeZone,
  final pulumi.Input<bool?>? enableAutomaticUpdates,

  /// Should all of the disks (including the temp disk) attached to this Virtual Machine be encrypted by enabling Encryption at Host?
  final pulumi.Input<bool?>? encryptionAtHostEnabled,

  /// Specifies what should happen when the Virtual Machine is evicted for price reasons when using a Spot instance. Possible values are `Deallocate` and `Delete`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This can only be configured when `priority` is set to `Spot`.
  final pulumi.Input<String?>? evictionPolicy,

  /// Specifies the duration allocated for all extensions to start. The time duration should be between 15 minutes and 120 minutes (inclusive) and should be specified in ISO 8601 format. Defaults to `PT1H30M`.
  final pulumi.Input<String?>? extensionsTimeBudget,

  /// One or more `galleryApplication` blocks as defined below.
  ///
  /// &gt; **Note** Gallery Application Assignments can be defined either directly on `azure.compute.WindowsVirtualMachine` resource, or using the `azure.compute.GalleryApplicationAssignment` resource - but the two approaches cannot be used together. If both are used with the same Virtual Machine, spurious changes will occur. If `azure.compute.GalleryApplicationAssignment` is used, it's recommended to use `ignoreChanges` for the `galleryApplication` block on the corresponding `azure.compute.WindowsVirtualMachine` resource, to avoid a persistent diff when using this resource.
  final pulumi.Input<List<WindowsVirtualMachineGalleryApplication>?>?
  galleryApplications,

  /// Should the VM be patched without requiring a reboot? Possible values are `true` or `false`. Defaults to `false`. For more information about hot patching please see the [product documentation](https://docs.microsoft.com/azure/automanage/automanage-hotpatch).
  ///
  /// &gt; **NOTE:** Hotpatching can only be enabled if the `patchMode` is set to `AutomaticByPlatform`, the `provisionVmAgent` is set to `true`, your `sourceImageReference` references a hotpatching enabled image, and the VM's `size` is set to a [Azure generation 2](https://docs.microsoft.com/azure/virtual-machines/generation-2#generation-2-vm-sizes) VM. An example of how to correctly configure a Windows Virtual Machine to use the `hotpatchingEnabled` field can be found in the `./examples/virtual-machines/windows/hotpatching-enabled` directory within the GitHub Repository.
  final pulumi.Input<bool?>? hotpatchingEnabled,

  /// An `identity` block as defined below.
  final pulumi.Input<WindowsVirtualMachineIdentity?>? identity,

  /// Specifies the type of on-premise license (also known as [Azure Hybrid Use Benefit](https://docs.microsoft.com/windows-server/get-started/azure-hybrid-benefit)) which should be used for this Virtual Machine. Possible values are `None`, `Windows_Client` and `Windows_Server`.
  final pulumi.Input<String?>? licenseType,

  /// The Azure location where the Windows Virtual Machine should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The maximum price you're willing to pay for this Virtual Machine, in US Dollars; which must be greater than the current spot price. If this bid price falls below the current spot price the Virtual Machine will be evicted using the `evictionPolicy`. Defaults to `-1`, which means that the Virtual Machine should not be evicted for price reasons.
  ///
  /// &gt; **NOTE:** This can only be configured when `priority` is set to `Spot`.
  final pulumi.Input<double?>? maxBidPrice,

  /// The name of the Windows Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// . A list of Network Interface IDs which should be attached to this Virtual Machine. The first Network Interface ID in this list will be the Primary Network Interface on the Virtual Machine.
  final pulumi.Input<List<String>?>? networkInterfaceIds,

  /// An `osDisk` block as defined below.
  final pulumi.Input<WindowsVirtualMachineOsDisk?>? osDisk,

  /// A `osImageNotification` block as defined below.
  final pulumi.Input<WindowsVirtualMachineOsImageNotification?>?
  osImageNotification,

  /// The ID of an existing Managed Disk to use as the OS Disk for this Windows Virtual Machine. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When specifying an existing Managed Disk it is not currently possible to subsequently manage the Operating System Profile properties: `adminUsername`, `adminPassword`, `bypassPlatformSafetyChecksOnUserScheduleEnabled`, `computerName`, `customData`, `provisionVmAgent`, `patchMode`, `patchAssessmentMode`, or `rebootSetting`.
  final pulumi.Input<String?>? osManagedDiskId,

  /// Specifies the mode of VM Guest Patching for the Virtual Machine. Possible values are `AutomaticByPlatform` or `ImageDefault`. Defaults to `ImageDefault`.
  ///
  /// &gt; **NOTE:** If the `patchAssessmentMode` is set to `AutomaticByPlatform` then the `provisionVmAgent` field must be set to `true`.
  final pulumi.Input<String?>? patchAssessmentMode,

  /// Specifies the mode of in-guest patching to this Windows Virtual Machine. Possible values are `Manual`, `AutomaticByOS` and `AutomaticByPlatform`. Defaults to `AutomaticByOS`. For more information on patch modes please see the [product documentation](https://docs.microsoft.com/azure/virtual-machines/automatic-vm-guest-patching#patch-orchestration-modes).
  ///
  /// &gt; **NOTE:** If `patchMode` is set to `AutomaticByPlatform` then `provisionVmAgent` must also be set to `true`. If the Virtual Machine is using a hotpatching enabled image the `patchMode` must always be set to `AutomaticByPlatform`.
  final pulumi.Input<String?>? patchMode,

  /// A `plan` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<WindowsVirtualMachinePlan?>? plan,

  /// Specifies the Platform Fault Domain in which this Windows Virtual Machine should be created. Defaults to `-1`, which means this will be automatically assigned to a fault domain that best maintains balance across the available fault domains. Changing this forces a new Windows Virtual Machine to be created.
  final pulumi.Input<int?>? platformFaultDomain,

  /// Specifies the priority of this Virtual Machine. Possible values are `Regular` and `Spot`. Defaults to `Regular`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? priority,

  /// The Primary Private IP Address assigned to this Virtual Machine.
  final pulumi.Input<String?>? privateIpAddress,

  /// A list of Private IP Addresses assigned to this Virtual Machine.
  final pulumi.Input<List<String>?>? privateIpAddresses,

  /// Should the Azure VM Agent be provisioned on this Virtual Machine? Defaults to `true`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** If `provisionVmAgent` is set to `false` then `allowExtensionOperations` must also be set to `false`.
  final pulumi.Input<bool?>? provisionVmAgent,

  /// The ID of the Proximity Placement Group which the Virtual Machine should be assigned to.
  final pulumi.Input<String?>? proximityPlacementGroupId,

  /// The Primary Public IP Address assigned to this Virtual Machine.
  final pulumi.Input<String?>? publicIpAddress,

  /// A list of the Public IP Addresses assigned to this Virtual Machine.
  final pulumi.Input<List<String>?>? publicIpAddresses,

  /// Specifies the reboot setting for platform scheduled patching. Possible values are `Always`, `IfRequired` and `Never`.
  ///
  /// &gt; **NOTE:** `rebootSetting` can only be set when `patchMode` is set to `AutomaticByPlatform`.
  final pulumi.Input<String?>? rebootSetting,

  /// The name of the Resource Group in which the Windows Virtual Machine should be exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// One or more `secret` blocks as defined below.
  final pulumi.Input<List<WindowsVirtualMachineSecret>?>? secrets,

  /// Specifies if Secure Boot and Trusted Launch is enabled for the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? secureBootEnabled,

  /// The SKU which should be used for this Virtual Machine, such as `Standard_D4_v5`.
  final pulumi.Input<String?>? size,

  /// The ID of the Image which this Virtual Machine should be created from. Changing this forces a new resource to be created. Possible Image ID types include `Image ID`s, `Shared Image ID`s, `Shared Image Version ID`s, `Community Gallery Image ID`s, `Community Gallery Image Version ID`s, `Shared Gallery Image ID`s and `Shared Gallery Image Version ID`s.
  ///
  /// &gt; **NOTE:** One of either `sourceImageId` or `sourceImageReference` must be set.
  final pulumi.Input<String?>? sourceImageId,

  /// A `sourceImageReference` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** One of either `sourceImageId` or `sourceImageReference` must be set.
  final pulumi.Input<WindowsVirtualMachineSourceImageReference?>?
  sourceImageReference,

  /// A mapping of tags which should be assigned to this Virtual Machine.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `terminationNotification` block as defined below.
  final pulumi.Input<WindowsVirtualMachineTerminationNotification?>?
  terminationNotification,

  /// Specifies the Time Zone which should be used by the Virtual Machine, [the possible values are defined here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? timezone,

  /// The Base64-Encoded User Data which should be used for this Virtual Machine.
  final pulumi.Input<String?>? userData,

  /// A 128-bit identifier which uniquely identifies this Virtual Machine.
  final pulumi.Input<String?>? virtualMachineId,

  /// Specifies the Orchestrated Virtual Machine Scale Set that this Virtual Machine should be created within.
  ///
  /// &gt; **NOTE:** To update `virtualMachineScaleSetId` the Preview Feature `Microsoft.Compute/SingleFDAttachDetachVMToVmss` needs to be enabled, see [the documentation](https://review.learn.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-attach-detach-vm#enroll-in-the-preview) for more information.
  ///
  /// &gt; **NOTE:** Orchestrated Virtual Machine Scale Sets can be provisioned using [the `azure.compute.OrchestratedVirtualMachineScaleSet` resource](https://www.terraform.io/docs/providers/azurerm/r/orchestrated_virtual_machine_scale_set.html).
  ///
  /// &gt; **NOTE:** To attach an existing VM to a Virtual Machine Scale Set, the scale set must have `singlePlacementGroup` set to `false`, see [the documentation](https://learn.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-attach-detach-vm?tabs=portal-1%2Cportal-2%2Cportal-3#limitations-for-attaching-an-existing-vm-to-a-scale-set) for more information.
  final pulumi.Input<String?>? virtualMachineScaleSetId,

  /// Specifies whether VMAgent Platform Updates is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? vmAgentPlatformUpdatesEnabled,

  /// Specifies if vTPM (virtual Trusted Platform Module) and Trusted Launch is enabled for the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? vtpmEnabled,

  /// One or more `winrmListener` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<WindowsVirtualMachineWinrmListener>?>? winrmListeners,

  /// * `zones` - (Optional) Specifies the Availability Zone in which this Windows Virtual Machine should be located. Changing this forces a new Windows Virtual Machine to be created.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineAdditionalCapabilities,
            Map<String, dynamic>
          >(additionalCapabilities, (value) => value.toMap()),
      'additionalUnattendContents':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsVirtualMachineAdditionalUnattendContent>,
            List<Map<String, dynamic>>
          >(
            additionalUnattendContents,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsVirtualMachineAdditionalUnattendContent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'adminPassword': ?adminPassword,
      'adminUsername': ?adminUsername,
      'allowExtensionOperations': ?allowExtensionOperations,
      'automaticUpdatesEnabled': ?automaticUpdatesEnabled,
      'availabilitySetId': ?availabilitySetId,
      'bootDiagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineBootDiagnostics,
            Map<String, dynamic>
          >(bootDiagnostics, (value) => value.toMap()),
      'bypassPlatformSafetyChecksOnUserScheduleEnabled':
          ?bypassPlatformSafetyChecksOnUserScheduleEnabled,
      'capacityReservationGroupId': ?capacityReservationGroupId,
      'computerName': ?computerName,
      'customData': ?customData,
      'dedicatedHostGroupId': ?dedicatedHostGroupId,
      'dedicatedHostId': ?dedicatedHostId,
      'diskControllerType': ?diskControllerType,
      'edgeZone': ?edgeZone,
      'enableAutomaticUpdates': ?enableAutomaticUpdates,
      'encryptionAtHostEnabled': ?encryptionAtHostEnabled,
      'evictionPolicy': ?evictionPolicy,
      'extensionsTimeBudget': ?extensionsTimeBudget,
      'galleryApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsVirtualMachineGalleryApplication>,
            List<Map<String, dynamic>>
          >(
            galleryApplications,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsVirtualMachineGalleryApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hotpatchingEnabled': ?hotpatchingEnabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'location': ?location,
      'maxBidPrice': ?maxBidPrice,
      'name': ?name,
      'networkInterfaceIds': ?networkInterfaceIds,
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineOsDisk,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
      'osImageNotification':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineOsImageNotification,
            Map<String, dynamic>
          >(osImageNotification, (value) => value.toMap()),
      'osManagedDiskId': ?osManagedDiskId,
      'patchAssessmentMode': ?patchAssessmentMode,
      'patchMode': ?patchMode,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachinePlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'platformFaultDomain': ?platformFaultDomain,
      'priority': ?priority,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddresses': ?privateIpAddresses,
      'provisionVmAgent': ?provisionVmAgent,
      'proximityPlacementGroupId': ?proximityPlacementGroupId,
      'publicIpAddress': ?publicIpAddress,
      'publicIpAddresses': ?publicIpAddresses,
      'rebootSetting': ?rebootSetting,
      'resourceGroupName': ?resourceGroupName,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsVirtualMachineSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsVirtualMachineSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secureBootEnabled': ?secureBootEnabled,
      'size': ?size,
      'sourceImageId': ?sourceImageId,
      'sourceImageReference':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineSourceImageReference,
            Map<String, dynamic>
          >(sourceImageReference, (value) => value.toMap()),
      'tags': ?tags,
      'terminationNotification':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsVirtualMachineTerminationNotification,
            Map<String, dynamic>
          >(terminationNotification, (value) => value.toMap()),
      'timezone': ?timezone,
      'userData': ?userData,
      'virtualMachineId': ?virtualMachineId,
      'virtualMachineScaleSetId': ?virtualMachineScaleSetId,
      'vmAgentPlatformUpdatesEnabled': ?vmAgentPlatformUpdatesEnabled,
      'vtpmEnabled': ?vtpmEnabled,
      'winrmListeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsVirtualMachineWinrmListener>,
            List<Map<String, dynamic>>
          >(
            winrmListeners,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsVirtualMachineWinrmListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptionalObjectInput(
        map['additionalCapabilities'],
        WindowsVirtualMachineAdditionalCapabilities.fromMap,
      ),
      additionalUnattendContents: pulumi.decodeOptionalInput(
        map['additionalUnattendContents'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsVirtualMachineAdditionalUnattendContent.fromMap,
        ),
      ),
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeOptionalInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      allowExtensionOperations: pulumi.decodeOptionalInput(
        map['allowExtensionOperations'],
        pulumi.decodeBool,
      ),
      automaticUpdatesEnabled: pulumi.decodeOptionalInput(
        map['automaticUpdatesEnabled'],
        pulumi.decodeBool,
      ),
      availabilitySetId: pulumi.decodeOptionalInput(
        map['availabilitySetId'],
        pulumi.decodeString,
      ),
      bootDiagnostics: pulumi.decodeOptionalObjectInput(
        map['bootDiagnostics'],
        WindowsVirtualMachineBootDiagnostics.fromMap,
      ),
      bypassPlatformSafetyChecksOnUserScheduleEnabled: pulumi
          .decodeOptionalInput(
            map['bypassPlatformSafetyChecksOnUserScheduleEnabled'],
            pulumi.decodeBool,
          ),
      capacityReservationGroupId: pulumi.decodeOptionalInput(
        map['capacityReservationGroupId'],
        pulumi.decodeString,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      customData: pulumi.decodeOptionalInput(
        map['customData'],
        pulumi.decodeString,
      ),
      dedicatedHostGroupId: pulumi.decodeOptionalInput(
        map['dedicatedHostGroupId'],
        pulumi.decodeString,
      ),
      dedicatedHostId: pulumi.decodeOptionalInput(
        map['dedicatedHostId'],
        pulumi.decodeString,
      ),
      diskControllerType: pulumi.decodeOptionalInput(
        map['diskControllerType'],
        pulumi.decodeString,
      ),
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      enableAutomaticUpdates: pulumi.decodeOptionalInput(
        map['enableAutomaticUpdates'],
        pulumi.decodeBool,
      ),
      encryptionAtHostEnabled: pulumi.decodeOptionalInput(
        map['encryptionAtHostEnabled'],
        pulumi.decodeBool,
      ),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      extensionsTimeBudget: pulumi.decodeOptionalInput(
        map['extensionsTimeBudget'],
        pulumi.decodeString,
      ),
      galleryApplications: pulumi.decodeOptionalInput(
        map['galleryApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsVirtualMachineGalleryApplication.fromMap,
        ),
      ),
      hotpatchingEnabled: pulumi.decodeOptionalInput(
        map['hotpatchingEnabled'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        WindowsVirtualMachineIdentity.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxBidPrice: pulumi.decodeOptionalInput(
        map['maxBidPrice'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkInterfaceIds: pulumi.decodeOptionalInput(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        WindowsVirtualMachineOsDisk.fromMap,
      ),
      osImageNotification: pulumi.decodeOptionalObjectInput(
        map['osImageNotification'],
        WindowsVirtualMachineOsImageNotification.fromMap,
      ),
      osManagedDiskId: pulumi.decodeOptionalInput(
        map['osManagedDiskId'],
        pulumi.decodeString,
      ),
      patchAssessmentMode: pulumi.decodeOptionalInput(
        map['patchAssessmentMode'],
        pulumi.decodeString,
      ),
      patchMode: pulumi.decodeOptionalInput(
        map['patchMode'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        WindowsVirtualMachinePlan.fromMap,
      ),
      platformFaultDomain: pulumi.decodeOptionalInput(
        map['platformFaultDomain'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeOptionalInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisionVmAgent: pulumi.decodeOptionalInput(
        map['provisionVmAgent'],
        pulumi.decodeBool,
      ),
      proximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['proximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rebootSetting: pulumi.decodeOptionalInput(
        map['rebootSetting'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) =>
            pulumi.decodeObjectList(value, WindowsVirtualMachineSecret.fromMap),
      ),
      secureBootEnabled: pulumi.decodeOptionalInput(
        map['secureBootEnabled'],
        pulumi.decodeBool,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      sourceImageId: pulumi.decodeOptionalInput(
        map['sourceImageId'],
        pulumi.decodeString,
      ),
      sourceImageReference: pulumi.decodeOptionalObjectInput(
        map['sourceImageReference'],
        WindowsVirtualMachineSourceImageReference.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      terminationNotification: pulumi.decodeOptionalObjectInput(
        map['terminationNotification'],
        WindowsVirtualMachineTerminationNotification.fromMap,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      virtualMachineId: pulumi.decodeOptionalInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
      virtualMachineScaleSetId: pulumi.decodeOptionalInput(
        map['virtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
      vmAgentPlatformUpdatesEnabled: pulumi.decodeOptionalInput(
        map['vmAgentPlatformUpdatesEnabled'],
        pulumi.decodeBool,
      ),
      vtpmEnabled: pulumi.decodeOptionalInput(
        map['vtpmEnabled'],
        pulumi.decodeBool,
      ),
      winrmListeners: pulumi.decodeOptionalInput(
        map['winrmListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsVirtualMachineWinrmListener.fromMap,
        ),
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
