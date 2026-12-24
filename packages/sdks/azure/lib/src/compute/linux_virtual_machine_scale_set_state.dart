// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_virtual_machine_scale_set_additional_capabilities.dart';
import 'linux_virtual_machine_scale_set_admin_ssh_key.dart';
import 'linux_virtual_machine_scale_set_automatic_instance_repair.dart';
import 'linux_virtual_machine_scale_set_automatic_os_upgrade_policy.dart';
import 'linux_virtual_machine_scale_set_boot_diagnostics.dart';
import 'linux_virtual_machine_scale_set_data_disk.dart';
import 'linux_virtual_machine_scale_set_extension.dart';
import 'linux_virtual_machine_scale_set_gallery_application.dart';
import 'linux_virtual_machine_scale_set_identity.dart';
import 'linux_virtual_machine_scale_set_network_interface.dart';
import 'linux_virtual_machine_scale_set_os_disk.dart';
import 'linux_virtual_machine_scale_set_plan.dart';
import 'linux_virtual_machine_scale_set_rolling_upgrade_policy.dart';
import 'linux_virtual_machine_scale_set_scale_in.dart';
import 'linux_virtual_machine_scale_set_secret.dart';
import 'linux_virtual_machine_scale_set_source_image_reference.dart';
import 'linux_virtual_machine_scale_set_spot_restore.dart';
import 'linux_virtual_machine_scale_set_termination_notification.dart';

/// Input properties used for looking up and filtering LinuxVirtualMachineScaleSet resources.
class const LinuxVirtualMachineScaleSetState({
  /// An `additionalCapabilities` block as defined below.
  final pulumi.Input<LinuxVirtualMachineScaleSetAdditionalCapabilities?>?
  additionalCapabilities,

  /// The Password which should be used for the local-administrator on this Virtual Machine. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When an `adminPassword` is specified `disablePasswordAuthentication` must be set to `false`.
  ///
  /// &gt; **Note:** One of either `adminPassword` or `adminSshKey` must be specified.
  final pulumi.Input<String?>? adminPassword,

  /// One or more `adminSshKey` blocks as defined below.
  ///
  /// &gt; **Note:** One of either `adminPassword` or `adminSshKey` must be specified.
  final pulumi.Input<List<LinuxVirtualMachineScaleSetAdminSshKey>?>?
  adminSshKeys,

  /// The username of the local administrator on each Virtual Machine Scale Set instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? adminUsername,

  /// An `automaticInstanceRepair` block as defined below. To enable the automatic instance repair, this Virtual Machine Scale Set must have a valid `healthProbeId` or an [Application Health Extension](https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-health-extension).
  ///
  /// &gt; **Note:** For more information about Automatic Instance Repair, please refer to the [product documentation](https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-automatic-instance-repairs).
  final pulumi.Input<LinuxVirtualMachineScaleSetAutomaticInstanceRepair?>?
  automaticInstanceRepair,

  /// An `automaticOsUpgradePolicy` block as defined below. This can only be specified when `upgradeMode` is set to either `Automatic` or `Rolling`.
  final pulumi.Input<LinuxVirtualMachineScaleSetAutomaticOsUpgradePolicy?>?
  automaticOsUpgradePolicy,

  /// A `bootDiagnostics` block as defined below.
  final pulumi.Input<LinuxVirtualMachineScaleSetBootDiagnostics?>?
  bootDiagnostics,

  /// Specifies the ID of the Capacity Reservation Group which the Virtual Machine Scale Set should be allocated to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `capacityReservationGroupId` cannot be used with `proximityPlacementGroupId`
  ///
  /// &gt; **Note:** `singlePlacementGroup` must be set to `false` when `capacityReservationGroupId` is specified.
  final pulumi.Input<String?>? capacityReservationGroupId,

  /// The prefix which should be used for the name of the Virtual Machines in this Scale Set. If unspecified this defaults to the value for the `name` field. If the value of the `name` field is not a valid `computerNamePrefix`, then you must specify `computerNamePrefix`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? computerNamePrefix,

  /// The Base64-Encoded Custom Data which should be used for this Virtual Machine Scale Set.
  ///
  /// &gt; **Note:** When Custom Data has been configured, it's not possible to remove it without tainting the Virtual Machine Scale Set, due to a limitation of the Azure API.
  final pulumi.Input<String?>? customData,

  /// One or more `dataDisk` blocks as defined below.
  final pulumi.Input<List<LinuxVirtualMachineScaleSetDataDisk>?>? dataDisks,

  /// Should Password Authentication be disabled on this Virtual Machine Scale Set? Defaults to `true`.
  ///
  /// &gt; **Note:** In general we'd recommend using SSH Keys for authentication rather than Passwords - but there's tradeoff's to each - please [see this thread for more information](https://security.stackexchange.com/questions/69407/why-is-using-an-ssh-key-more-secure-than-using-passwords).
  ///
  /// &gt; **Note:** When a `adminPassword` is specified `disablePasswordAuthentication` must be set to `false`.
  final pulumi.Input<bool?>? disablePasswordAuthentication,

  /// Should Virtual Machine Extensions be run on Overprovisioned Virtual Machines in the Scale Set? Defaults to `false`.
  final pulumi.Input<bool?>? doNotRunExtensionsOnOverprovisionedMachines,

  /// Specifies the Edge Zone within the Azure Region where this Linux Virtual Machine Scale Set should exist. Changing this forces a new Linux Virtual Machine Scale Set to be created.
  final pulumi.Input<String?>? edgeZone,

  /// Should all of the disks (including the temp disk) attached to this Virtual Machine be encrypted by enabling Encryption at Host?
  final pulumi.Input<bool?>? encryptionAtHostEnabled,

  /// Specifies the eviction policy for Virtual Machines in this Scale Set. Possible values are `Deallocate` and `Delete`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This can only be configured when `priority` is set to `Spot`.
  final pulumi.Input<String?>? evictionPolicy,

  /// Should extension operations be allowed on the Virtual Machine Scale Set? Possible values are `true` or `false`. Defaults to `true`. Changing this forces a new Linux Virtual Machine Scale Set to be created.
  ///
  /// &gt; **Note:** `extensionOperationsEnabled` may only be set to `false` if there are no extensions defined in the `extension` field.
  final pulumi.Input<bool?>? extensionOperationsEnabled,

  /// One or more `extension` blocks as defined below
  final pulumi.Input<List<LinuxVirtualMachineScaleSetExtension>?>? extensions,

  /// Specifies the duration allocated for all extensions to start. The time duration should be between `15` minutes and `120` minutes (inclusive) and should be specified in ISO 8601 format. Defaults to `PT1H30M`.
  final pulumi.Input<String?>? extensionsTimeBudget,

  /// One or more `galleryApplication` blocks as defined below.
  final pulumi.Input<List<LinuxVirtualMachineScaleSetGalleryApplication>?>?
  galleryApplications,

  /// The ID of a Load Balancer Probe which should be used to determine the health of an instance. This is Required and can only be specified when `upgradeMode` is set to `Automatic` or `Rolling`.
  final pulumi.Input<String?>? healthProbeId,

  /// Specifies the ID of the dedicated host group that the virtual machine scale set resides in. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hostGroupId,

  /// An `identity` block as defined below.
  final pulumi.Input<LinuxVirtualMachineScaleSetIdentity?>? identity,

  /// The number of Virtual Machines in the Scale Set. Defaults to `0`.
  ///
  /// &gt; **NOTE:** If you're using AutoScaling, you may wish to use [`Ignore Changes` functionality](https://www.pulumi.com/docs/intro/concepts/programming-model/#ignorechanges) to ignore changes to this field.
  final pulumi.Input<int?>? instances,

  /// The Azure location where the Linux Virtual Machine Scale Set should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The maximum price you're willing to pay for each Virtual Machine in this Scale Set, in US Dollars; which must be greater than the current spot price. If this bid price falls below the current spot price the Virtual Machines in the Scale Set will be evicted using the `evictionPolicy`. Defaults to `-1`, which means that each Virtual Machine in this Scale Set should not be evicted for price reasons.
  ///
  /// &gt; **Note:** This can only be configured when `priority` is set to `Spot`.
  final pulumi.Input<double?>? maxBidPrice,

  /// The name of the Linux Virtual Machine Scale Set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `networkInterface` blocks as defined below.
  final pulumi.Input<List<LinuxVirtualMachineScaleSetNetworkInterface>?>?
  networkInterfaces,

  /// An `osDisk` block as defined below.
  final pulumi.Input<LinuxVirtualMachineScaleSetOsDisk?>? osDisk,

  /// Should Azure over-provision Virtual Machines in this Scale Set? This means that multiple Virtual Machines will be provisioned and Azure will keep the instances which become available first - which improves provisioning success rates and improves deployment time. You're not billed for these over-provisioned VM's and they don't count towards the Subscription Quota. Defaults to `true`.
  final pulumi.Input<bool?>? overprovision,

  /// A `plan` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When using an image from Azure Marketplace a `plan` must be specified.
  final pulumi.Input<LinuxVirtualMachineScaleSetPlan?>? plan,

  /// Specifies the number of fault domains that are used by this Linux Virtual Machine Scale Set. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? platformFaultDomainCount,

  /// The Priority of this Virtual Machine Scale Set. Possible values are `Regular` and `Spot`. Defaults to `Regular`. Changing this value forces a new resource.
  ///
  /// &gt; **Note:** When `priority` is set to `Spot` an `evictionPolicy` must be specified.
  final pulumi.Input<String?>? priority,

  /// Should the Azure VM Agent be provisioned on each Virtual Machine in the Scale Set? Defaults to `true`. Changing this value forces a new resource to be created.
  final pulumi.Input<bool?>? provisionVmAgent,

  /// The ID of the Proximity Placement Group in which the Virtual Machine Scale Set should be assigned to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? proximityPlacementGroupId,

  /// Should resilient VM creation be enabled? When enabled, the service will attempt to create VMs in alternative fault domains or zones if the primary location fails during creation. Defaults to `false`.
  ///
  /// &gt; **Note:** `resilientVmCreationEnabled` is currently not supported in the `austriaeast`, `belgiumcentral`, `centraluseuap`, `chilecentral`, `indonesiacentral`, `israelnorthwest`, `malaysiawest`, `mexicocentral`, `newzealandnorth`, `southcentralus2`, `southindia`, `southeastus3`, `southwestus`, `eastasia`, `eastus`, `southcentralus`, `southeastasia`, and `westeurope` regions.
  final pulumi.Input<bool?>? resilientVmCreationEnabled,

  /// Should resilient VM deletion be enabled? When enabled, the service will use a more resilient deletion process that attempts to gracefully handle failures during VM termination. Defaults to `false`.
  ///
  /// &gt; **Note:** `resilientVmDeletionEnabled` is currently not supported in the `austriaeast`, `belgiumcentral`, `centraluseuap`, `chilecentral`, `indonesiacentral`, `israelnorthwest`, `malaysiawest`, `mexicocentral`, `newzealandnorth`, `southcentralus2`, `southindia`, `southeastus3`, `southwestus`, `eastasia`, `eastus`, `southcentralus`, `southeastasia`, and `westeurope` regions.
  final pulumi.Input<bool?>? resilientVmDeletionEnabled,

  /// The name of the Resource Group in which the Linux Virtual Machine Scale Set should be exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `rollingUpgradePolicy` block as defined below. This is Required and can only be specified when `upgradeMode` is set to `Automatic` or `Rolling`. Changing this forces a new resource to be created.
  final pulumi.Input<LinuxVirtualMachineScaleSetRollingUpgradePolicy?>?
  rollingUpgradePolicy,

  /// A `scaleIn` block as defined below.
  final pulumi.Input<LinuxVirtualMachineScaleSetScaleIn?>? scaleIn,

  /// One or more `secret` blocks as defined below.
  final pulumi.Input<List<LinuxVirtualMachineScaleSetSecret>?>? secrets,

  /// Specifies whether secure boot should be enabled on the virtual machine. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? secureBootEnabled,

  /// Should this Virtual Machine Scale Set be limited to a Single Placement Group, which means the number of instances will be capped at 100 Virtual Machines. Defaults to `true`.
  final pulumi.Input<bool?>? singlePlacementGroup,

  /// The Virtual Machine SKU for the Scale Set, such as `Standard_D4_v5`.
  final pulumi.Input<String?>? sku,

  /// The ID of an Image which each Virtual Machine in this Scale Set should be based on. Possible Image ID types include `Image ID`, `Shared Image ID`, `Shared Image Version ID`, `Community Gallery Image ID`, `Community Gallery Image Version ID`, `Shared Gallery Image ID` and `Shared Gallery Image Version ID`.
  ///
  /// &gt; **Note:** One of either `sourceImageId` or `sourceImageReference` must be set.
  final pulumi.Input<String?>? sourceImageId,

  /// A `sourceImageReference` block as defined below.
  ///
  /// &gt; **Note:** One of either `sourceImageId` or `sourceImageReference` must be set.
  final pulumi.Input<LinuxVirtualMachineScaleSetSourceImageReference?>?
  sourceImageReference,

  /// A `spotRestore` block as defined below.
  final pulumi.Input<LinuxVirtualMachineScaleSetSpotRestore?>? spotRestore,

  /// A mapping of tags which should be assigned to this Virtual Machine Scale Set.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `terminationNotification` block as defined below.
  final pulumi.Input<LinuxVirtualMachineScaleSetTerminationNotification?>?
  terminationNotification,

  /// The Unique ID for this Linux Virtual Machine Scale Set.
  final pulumi.Input<String?>? uniqueId,

  /// Specifies how Upgrades (e.g. changing the Image/SKU) should be performed to Virtual Machine Instances. Possible values are `Automatic`, `Manual` and `Rolling`. Defaults to `Manual`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** If rolling upgrades are configured and running on a Linux Virtual Machine Scale Set, they will be cancelled when Terraform tries to destroy the resource.
  final pulumi.Input<String?>? upgradeMode,

  /// The Base64-Encoded User Data which should be used for this Virtual Machine Scale Set.
  final pulumi.Input<String?>? userData,

  /// Specifies whether vTPM should be enabled on the virtual machine. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? vtpmEnabled,

  /// Should the Virtual Machines in this Scale Set be strictly evenly distributed across Availability Zones? Defaults to `false`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This can only be set to `true` when one or more `zones` are configured.
  final pulumi.Input<bool?>? zoneBalance,

  /// Specifies a list of Availability Zones in which this Linux Virtual Machine Scale Set should be located.
  ///
  /// &gt; **Note:** Updating `zones` to remove an existing zone forces a new Virtual Machine Scale Set to be created.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetAdditionalCapabilities,
            Map<String, dynamic>
          >(additionalCapabilities, (value) => value.toMap()),
      'adminPassword': ?adminPassword,
      'adminSshKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxVirtualMachineScaleSetAdminSshKey>,
            List<Map<String, dynamic>>
          >(
            adminSshKeys,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxVirtualMachineScaleSetAdminSshKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'adminUsername': ?adminUsername,
      'automaticInstanceRepair':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetAutomaticInstanceRepair,
            Map<String, dynamic>
          >(automaticInstanceRepair, (value) => value.toMap()),
      'automaticOsUpgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetAutomaticOsUpgradePolicy,
            Map<String, dynamic>
          >(automaticOsUpgradePolicy, (value) => value.toMap()),
      'bootDiagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetBootDiagnostics,
            Map<String, dynamic>
          >(bootDiagnostics, (value) => value.toMap()),
      'capacityReservationGroupId': ?capacityReservationGroupId,
      'computerNamePrefix': ?computerNamePrefix,
      'customData': ?customData,
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxVirtualMachineScaleSetDataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxVirtualMachineScaleSetDataDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disablePasswordAuthentication': ?disablePasswordAuthentication,
      'doNotRunExtensionsOnOverprovisionedMachines':
          ?doNotRunExtensionsOnOverprovisionedMachines,
      'edgeZone': ?edgeZone,
      'encryptionAtHostEnabled': ?encryptionAtHostEnabled,
      'evictionPolicy': ?evictionPolicy,
      'extensionOperationsEnabled': ?extensionOperationsEnabled,
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxVirtualMachineScaleSetExtension>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxVirtualMachineScaleSetExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensionsTimeBudget': ?extensionsTimeBudget,
      'galleryApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxVirtualMachineScaleSetGalleryApplication>,
            List<Map<String, dynamic>>
          >(
            galleryApplications,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxVirtualMachineScaleSetGalleryApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthProbeId': ?healthProbeId,
      'hostGroupId': ?hostGroupId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'instances': ?instances,
      'location': ?location,
      'maxBidPrice': ?maxBidPrice,
      'name': ?name,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxVirtualMachineScaleSetNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxVirtualMachineScaleSetNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetOsDisk,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
      'overprovision': ?overprovision,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'priority': ?priority,
      'provisionVmAgent': ?provisionVmAgent,
      'proximityPlacementGroupId': ?proximityPlacementGroupId,
      'resilientVmCreationEnabled': ?resilientVmCreationEnabled,
      'resilientVmDeletionEnabled': ?resilientVmDeletionEnabled,
      'resourceGroupName': ?resourceGroupName,
      'rollingUpgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetRollingUpgradePolicy,
            Map<String, dynamic>
          >(rollingUpgradePolicy, (value) => value.toMap()),
      'scaleIn':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetScaleIn,
            Map<String, dynamic>
          >(scaleIn, (value) => value.toMap()),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxVirtualMachineScaleSetSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxVirtualMachineScaleSetSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secureBootEnabled': ?secureBootEnabled,
      'singlePlacementGroup': ?singlePlacementGroup,
      'sku': ?sku,
      'sourceImageId': ?sourceImageId,
      'sourceImageReference':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetSourceImageReference,
            Map<String, dynamic>
          >(sourceImageReference, (value) => value.toMap()),
      'spotRestore':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetSpotRestore,
            Map<String, dynamic>
          >(spotRestore, (value) => value.toMap()),
      'tags': ?tags,
      'terminationNotification':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxVirtualMachineScaleSetTerminationNotification,
            Map<String, dynamic>
          >(terminationNotification, (value) => value.toMap()),
      'uniqueId': ?uniqueId,
      'upgradeMode': ?upgradeMode,
      'userData': ?userData,
      'vtpmEnabled': ?vtpmEnabled,
      'zoneBalance': ?zoneBalance,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptionalObjectInput(
        map['additionalCapabilities'],
        LinuxVirtualMachineScaleSetAdditionalCapabilities.fromMap,
      ),
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminSshKeys: pulumi.decodeOptionalInput(
        map['adminSshKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxVirtualMachineScaleSetAdminSshKey.fromMap,
        ),
      ),
      adminUsername: pulumi.decodeOptionalInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      automaticInstanceRepair: pulumi.decodeOptionalObjectInput(
        map['automaticInstanceRepair'],
        LinuxVirtualMachineScaleSetAutomaticInstanceRepair.fromMap,
      ),
      automaticOsUpgradePolicy: pulumi.decodeOptionalObjectInput(
        map['automaticOsUpgradePolicy'],
        LinuxVirtualMachineScaleSetAutomaticOsUpgradePolicy.fromMap,
      ),
      bootDiagnostics: pulumi.decodeOptionalObjectInput(
        map['bootDiagnostics'],
        LinuxVirtualMachineScaleSetBootDiagnostics.fromMap,
      ),
      capacityReservationGroupId: pulumi.decodeOptionalInput(
        map['capacityReservationGroupId'],
        pulumi.decodeString,
      ),
      computerNamePrefix: pulumi.decodeOptionalInput(
        map['computerNamePrefix'],
        pulumi.decodeString,
      ),
      customData: pulumi.decodeOptionalInput(
        map['customData'],
        pulumi.decodeString,
      ),
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxVirtualMachineScaleSetDataDisk.fromMap,
        ),
      ),
      disablePasswordAuthentication: pulumi.decodeOptionalInput(
        map['disablePasswordAuthentication'],
        pulumi.decodeBool,
      ),
      doNotRunExtensionsOnOverprovisionedMachines: pulumi.decodeOptionalInput(
        map['doNotRunExtensionsOnOverprovisionedMachines'],
        pulumi.decodeBool,
      ),
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      encryptionAtHostEnabled: pulumi.decodeOptionalInput(
        map['encryptionAtHostEnabled'],
        pulumi.decodeBool,
      ),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      extensionOperationsEnabled: pulumi.decodeOptionalInput(
        map['extensionOperationsEnabled'],
        pulumi.decodeBool,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxVirtualMachineScaleSetExtension.fromMap,
        ),
      ),
      extensionsTimeBudget: pulumi.decodeOptionalInput(
        map['extensionsTimeBudget'],
        pulumi.decodeString,
      ),
      galleryApplications: pulumi.decodeOptionalInput(
        map['galleryApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxVirtualMachineScaleSetGalleryApplication.fromMap,
        ),
      ),
      healthProbeId: pulumi.decodeOptionalInput(
        map['healthProbeId'],
        pulumi.decodeString,
      ),
      hostGroupId: pulumi.decodeOptionalInput(
        map['hostGroupId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        LinuxVirtualMachineScaleSetIdentity.fromMap,
      ),
      instances: pulumi.decodeOptionalInput(map['instances'], pulumi.decodeInt),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxBidPrice: pulumi.decodeOptionalInput(
        map['maxBidPrice'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxVirtualMachineScaleSetNetworkInterface.fromMap,
        ),
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        LinuxVirtualMachineScaleSetOsDisk.fromMap,
      ),
      overprovision: pulumi.decodeOptionalInput(
        map['overprovision'],
        pulumi.decodeBool,
      ),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        LinuxVirtualMachineScaleSetPlan.fromMap,
      ),
      platformFaultDomainCount: pulumi.decodeOptionalInput(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeString,
      ),
      provisionVmAgent: pulumi.decodeOptionalInput(
        map['provisionVmAgent'],
        pulumi.decodeBool,
      ),
      proximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['proximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      resilientVmCreationEnabled: pulumi.decodeOptionalInput(
        map['resilientVmCreationEnabled'],
        pulumi.decodeBool,
      ),
      resilientVmDeletionEnabled: pulumi.decodeOptionalInput(
        map['resilientVmDeletionEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rollingUpgradePolicy: pulumi.decodeOptionalObjectInput(
        map['rollingUpgradePolicy'],
        LinuxVirtualMachineScaleSetRollingUpgradePolicy.fromMap,
      ),
      scaleIn: pulumi.decodeOptionalObjectInput(
        map['scaleIn'],
        LinuxVirtualMachineScaleSetScaleIn.fromMap,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxVirtualMachineScaleSetSecret.fromMap,
        ),
      ),
      secureBootEnabled: pulumi.decodeOptionalInput(
        map['secureBootEnabled'],
        pulumi.decodeBool,
      ),
      singlePlacementGroup: pulumi.decodeOptionalInput(
        map['singlePlacementGroup'],
        pulumi.decodeBool,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      sourceImageId: pulumi.decodeOptionalInput(
        map['sourceImageId'],
        pulumi.decodeString,
      ),
      sourceImageReference: pulumi.decodeOptionalObjectInput(
        map['sourceImageReference'],
        LinuxVirtualMachineScaleSetSourceImageReference.fromMap,
      ),
      spotRestore: pulumi.decodeOptionalObjectInput(
        map['spotRestore'],
        LinuxVirtualMachineScaleSetSpotRestore.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      terminationNotification: pulumi.decodeOptionalObjectInput(
        map['terminationNotification'],
        LinuxVirtualMachineScaleSetTerminationNotification.fromMap,
      ),
      uniqueId: pulumi.decodeOptionalInput(
        map['uniqueId'],
        pulumi.decodeString,
      ),
      upgradeMode: pulumi.decodeOptionalInput(
        map['upgradeMode'],
        pulumi.decodeString,
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      vtpmEnabled: pulumi.decodeOptionalInput(
        map['vtpmEnabled'],
        pulumi.decodeBool,
      ),
      zoneBalance: pulumi.decodeOptionalInput(
        map['zoneBalance'],
        pulumi.decodeBool,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
