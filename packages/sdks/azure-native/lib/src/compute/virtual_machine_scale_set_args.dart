// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_capabilities.dart';
import 'automatic_repairs_policy.dart';
import 'extended_location.dart';
import 'plan.dart';
import 'priority_mix_policy.dart';
import 'resiliency_policy.dart';
import 'scale_in_policy.dart';
import 'scheduled_events_policy.dart';
import 'sku.dart';
import 'sku_profile.dart';
import 'spot_restore_policy.dart';
import 'sub_resource.dart';
import 'upgrade_policy.dart';
import 'virtual_machine_scale_set_identity.dart';
import 'virtual_machine_scale_set_vmprofile.dart';

/// {@template pulumi_compute_virtual_machine_scale_set_args_doc}
/// The set of arguments for VirtualMachineScaleSet.
/// {@endtemplate}
/// {@macro pulumi_compute_virtual_machine_scale_set_args_doc}
class const VirtualMachineScaleSetArgs({
  /// Specifies additional capabilities enabled or disabled on the Virtual Machines in the Virtual Machine Scale Set. For instance: whether the Virtual Machines have the capability to support attaching managed data disks with UltraSSD_LRS storage account type.
  final pulumi.Input<AdditionalCapabilities?>? additionalCapabilities,

  /// Policy for automatic repairs.
  final pulumi.Input<AutomaticRepairsPolicy?>? automaticRepairsPolicy,

  /// Optional property which must either be set to True or omitted.
  final pulumi.Input<bool?>? constrainedMaximumCapacity,

  /// When Overprovision is enabled, extensions are launched only on the requested number of VMs which are finally kept. This property will hence ensure that the extensions do not run on the extra overprovisioned VMs.
  final pulumi.Input<bool?>? doNotRunExtensionsOnOverprovisionedVMs,

  /// The extended location of the Virtual Machine Scale Set.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Specifies information about the dedicated host group that the virtual machine scale set resides in. Minimum api-version: 2020-06-01.
  final pulumi.Input<SubResource?>? hostGroup,

  /// The identity of the virtual machine scale set, if configured.
  final pulumi.Input<VirtualMachineScaleSetIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Specifies the orchestration mode for the virtual machine scale set.
  final pulumi.Input<dynamic>? orchestrationMode,

  /// Specifies whether the Virtual Machine Scale Set should be overprovisioned.
  final pulumi.Input<bool?>? overprovision,

  /// Specifies information about the marketplace image used to create the virtual machine. This element is only used for marketplace images. Before you can use a marketplace image from an API, you must enable the image for programmatic use.  In the Azure portal, find the marketplace image that you want to use and then click **Want to deploy programmatically, Get Started -&gt;**. Enter any required information and then click **Save**.
  final pulumi.Input<Plan?>? plan,

  /// Fault Domain count for each placement group.
  final pulumi.Input<int?>? platformFaultDomainCount,

  /// Specifies the desired targets for mixing Spot and Regular priority VMs within the same VMSS Flex instance.
  final pulumi.Input<PriorityMixPolicy?>? priorityMixPolicy,

  /// Specifies information about the proximity placement group that the virtual machine scale set should be assigned to. Minimum api-version: 2018-04-01.
  final pulumi.Input<SubResource?>? proximityPlacementGroup,

  /// Policy for Resiliency
  final pulumi.Input<ResiliencyPolicy?>? resiliencyPolicy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the policies applied when scaling in Virtual Machines in the Virtual Machine Scale Set.
  final pulumi.Input<ScaleInPolicy?>? scaleInPolicy,

  /// The ScheduledEventsPolicy.
  final pulumi.Input<ScheduledEventsPolicy?>? scheduledEventsPolicy,

  /// When true this limits the scale set to a single placement group, of max size 100 virtual machines. NOTE: If singlePlacementGroup is true, it may be modified to false. However, if singlePlacementGroup is false, it may not be modified to true.
  final pulumi.Input<bool?>? singlePlacementGroup,

  /// The virtual machine scale set sku.
  final pulumi.Input<Sku?>? sku,

  /// Specifies the sku profile for the virtual machine scale set.
  final pulumi.Input<SkuProfile?>? skuProfile,

  /// Specifies the Spot Restore properties for the virtual machine scale set.
  final pulumi.Input<SpotRestorePolicy?>? spotRestorePolicy,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The upgrade policy.
  final pulumi.Input<UpgradePolicy?>? upgradePolicy,

  /// The virtual machine profile.
  final pulumi.Input<VirtualMachineScaleSetVMProfile?>? virtualMachineProfile,

  /// The name of the VM scale set.
  final pulumi.Input<String?>? vmScaleSetName,

  /// Specifies the align mode between Virtual Machine Scale Set compute and storage Fault Domain count.
  final pulumi.Input<dynamic>? zonalPlatformFaultDomainAlignMode,

  /// Whether to force strictly even Virtual Machine distribution cross x-zones in case there is zone outage. zoneBalance property can only be set if the zones property of the scale set contains more than one zone. If there are no zones or only one zone specified, then zoneBalance property should not be set.
  final pulumi.Input<bool?>? zoneBalance,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalCapabilities,
            Map<String, dynamic>
          >(additionalCapabilities, (value) => value.toMap()),
      'automaticRepairsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticRepairsPolicy,
            Map<String, dynamic>
          >(automaticRepairsPolicy, (value) => value.toMap()),
      'constrainedMaximumCapacity': ?constrainedMaximumCapacity,
      'doNotRunExtensionsOnOverprovisionedVMs':
          ?doNotRunExtensionsOnOverprovisionedVMs,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'hostGroup':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(hostGroup, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'orchestrationMode': ?orchestrationMode,
      'overprovision': ?overprovision,
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'priorityMixPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PriorityMixPolicy,
            Map<String, dynamic>
          >(priorityMixPolicy, (value) => value.toMap()),
      'proximityPlacementGroup':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(proximityPlacementGroup, (value) => value.toMap()),
      'resiliencyPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResiliencyPolicy,
            Map<String, dynamic>
          >(resiliencyPolicy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'scaleInPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleInPolicy,
            Map<String, dynamic>
          >(scaleInPolicy, (value) => value.toMap()),
      'scheduledEventsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsPolicy,
            Map<String, dynamic>
          >(scheduledEventsPolicy, (value) => value.toMap()),
      'singlePlacementGroup': ?singlePlacementGroup,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'skuProfile':
          ?pulumi.Input.mapOptionalInputValue<SkuProfile, Map<String, dynamic>>(
            skuProfile,
            (value) => value.toMap(),
          ),
      'spotRestorePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SpotRestorePolicy,
            Map<String, dynamic>
          >(spotRestorePolicy, (value) => value.toMap()),
      'tags': ?tags,
      'upgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradePolicy,
            Map<String, dynamic>
          >(upgradePolicy, (value) => value.toMap()),
      'virtualMachineProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetVMProfile,
            Map<String, dynamic>
          >(virtualMachineProfile, (value) => value.toMap()),
      'vmScaleSetName': ?vmScaleSetName,
      'zonalPlatformFaultDomainAlignMode': ?zonalPlatformFaultDomainAlignMode,
      'zoneBalance': ?zoneBalance,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptionalObjectInput(
        map['additionalCapabilities'],
        AdditionalCapabilities.fromMap,
      ),
      automaticRepairsPolicy: pulumi.decodeOptionalObjectInput(
        map['automaticRepairsPolicy'],
        AutomaticRepairsPolicy.fromMap,
      ),
      constrainedMaximumCapacity: pulumi.decodeOptionalInput(
        map['constrainedMaximumCapacity'],
        pulumi.decodeBool,
      ),
      doNotRunExtensionsOnOverprovisionedVMs: pulumi.decodeOptionalInput(
        map['doNotRunExtensionsOnOverprovisionedVMs'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      hostGroup: pulumi.decodeOptionalObjectInput(
        map['hostGroup'],
        SubResource.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        VirtualMachineScaleSetIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      orchestrationMode: pulumi.decodeOptionalInput(
        map['orchestrationMode'],
        (value) => value,
      ),
      overprovision: pulumi.decodeOptionalInput(
        map['overprovision'],
        pulumi.decodeBool,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      platformFaultDomainCount: pulumi.decodeOptionalInput(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      priorityMixPolicy: pulumi.decodeOptionalObjectInput(
        map['priorityMixPolicy'],
        PriorityMixPolicy.fromMap,
      ),
      proximityPlacementGroup: pulumi.decodeOptionalObjectInput(
        map['proximityPlacementGroup'],
        SubResource.fromMap,
      ),
      resiliencyPolicy: pulumi.decodeOptionalObjectInput(
        map['resiliencyPolicy'],
        ResiliencyPolicy.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scaleInPolicy: pulumi.decodeOptionalObjectInput(
        map['scaleInPolicy'],
        ScaleInPolicy.fromMap,
      ),
      scheduledEventsPolicy: pulumi.decodeOptionalObjectInput(
        map['scheduledEventsPolicy'],
        ScheduledEventsPolicy.fromMap,
      ),
      singlePlacementGroup: pulumi.decodeOptionalInput(
        map['singlePlacementGroup'],
        pulumi.decodeBool,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      skuProfile: pulumi.decodeOptionalObjectInput(
        map['skuProfile'],
        SkuProfile.fromMap,
      ),
      spotRestorePolicy: pulumi.decodeOptionalObjectInput(
        map['spotRestorePolicy'],
        SpotRestorePolicy.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        UpgradePolicy.fromMap,
      ),
      virtualMachineProfile: pulumi.decodeOptionalObjectInput(
        map['virtualMachineProfile'],
        VirtualMachineScaleSetVMProfile.fromMap,
      ),
      vmScaleSetName: pulumi.decodeOptionalInput(
        map['vmScaleSetName'],
        pulumi.decodeString,
      ),
      zonalPlatformFaultDomainAlignMode: pulumi.decodeOptionalInput(
        map['zonalPlatformFaultDomainAlignMode'],
        (value) => value,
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
