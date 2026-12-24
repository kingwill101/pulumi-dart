// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_capabilities_response.dart';
import 'automatic_repairs_policy_response.dart';
import 'extended_location_response.dart';
import 'plan_response.dart';
import 'priority_mix_policy_response.dart';
import 'resiliency_policy_response.dart';
import 'scale_in_policy_response.dart';
import 'scheduled_events_policy_response.dart';
import 'sku_profile_response.dart';
import 'sku_response.dart';
import 'spot_restore_policy_response.dart';
import 'sub_resource_response.dart';
import 'system_data_response.dart';
import 'upgrade_policy_response.dart';
import 'virtual_machine_scale_set_identity_response.dart';
import 'virtual_machine_scale_set_vmprofile_response.dart';

/// Result data returned by getVirtualMachineScaleSet.
class const GetVirtualMachineScaleSetResult({
  /// Specifies additional capabilities enabled or disabled on the Virtual Machines in the Virtual Machine Scale Set. For instance: whether the Virtual Machines have the capability to support attaching managed data disks with UltraSSD_LRS storage account type.
  final AdditionalCapabilitiesResponse? additionalCapabilities,

  /// Policy for automatic repairs.
  final AutomaticRepairsPolicyResponse? automaticRepairsPolicy,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Optional property which must either be set to True or omitted.
  final bool? constrainedMaximumCapacity,

  /// When Overprovision is enabled, extensions are launched only on the requested number of VMs which are finally kept. This property will hence ensure that the extensions do not run on the extra overprovisioned VMs.
  final bool? doNotRunExtensionsOnOverprovisionedVMs,

  /// Etag is property returned in Create/Update/Get response of the VMSS, so that customer can supply it in the header to ensure optimistic updates
  final String? etag,

  /// The extended location of the Virtual Machine Scale Set.
  final ExtendedLocationResponse? extendedLocation,

  /// Specifies information about the dedicated host group that the virtual machine scale set resides in. Minimum api-version: 2020-06-01.
  final SubResourceResponse? hostGroup,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the virtual machine scale set, if configured.
  final VirtualMachineScaleSetIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Specifies the orchestration mode for the virtual machine scale set.
  final String? orchestrationMode,

  /// Specifies whether the Virtual Machine Scale Set should be overprovisioned.
  final bool? overprovision,

  /// Specifies information about the marketplace image used to create the virtual machine. This element is only used for marketplace images. Before you can use a marketplace image from an API, you must enable the image for programmatic use.  In the Azure portal, find the marketplace image that you want to use and then click **Want to deploy programmatically, Get Started -&gt;**. Enter any required information and then click **Save**.
  final PlanResponse? plan,

  /// Fault Domain count for each placement group.
  final int? platformFaultDomainCount,

  /// Specifies the desired targets for mixing Spot and Regular priority VMs within the same VMSS Flex instance.
  final PriorityMixPolicyResponse? priorityMixPolicy,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// Specifies information about the proximity placement group that the virtual machine scale set should be assigned to. Minimum api-version: 2018-04-01.
  final SubResourceResponse? proximityPlacementGroup,

  /// Policy for Resiliency
  final ResiliencyPolicyResponse? resiliencyPolicy,

  /// Specifies the policies applied when scaling in Virtual Machines in the Virtual Machine Scale Set.
  final ScaleInPolicyResponse? scaleInPolicy,

  /// The ScheduledEventsPolicy.
  final ScheduledEventsPolicyResponse? scheduledEventsPolicy,

  /// When true this limits the scale set to a single placement group, of max size 100 virtual machines. NOTE: If singlePlacementGroup is true, it may be modified to false. However, if singlePlacementGroup is false, it may not be modified to true.
  final bool? singlePlacementGroup,

  /// The virtual machine scale set sku.
  final SkuResponse? sku,

  /// Specifies the sku profile for the virtual machine scale set.
  final SkuProfileResponse? skuProfile,

  /// Specifies the Spot Restore properties for the virtual machine scale set.
  final SpotRestorePolicyResponse? spotRestorePolicy,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Specifies the time at which the Virtual Machine Scale Set resource was created. Minimum api-version: 2021-11-01.
  final String? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Specifies the ID which uniquely identifies a Virtual Machine Scale Set.
  final String? uniqueId,

  /// The upgrade policy.
  final UpgradePolicyResponse? upgradePolicy,

  /// The virtual machine profile.
  final VirtualMachineScaleSetVMProfileResponse? virtualMachineProfile,

  /// Specifies the align mode between Virtual Machine Scale Set compute and storage Fault Domain count.
  final String? zonalPlatformFaultDomainAlignMode,

  /// Whether to force strictly even Virtual Machine distribution cross x-zones in case there is zone outage. zoneBalance property can only be set if the zones property of the scale set contains more than one zone. If there are no zones or only one zone specified, then zoneBalance property should not be set.
  final bool? zoneBalance,

  /// The availability zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities': ?additionalCapabilities?.toMap(),
      'automaticRepairsPolicy': ?automaticRepairsPolicy?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'constrainedMaximumCapacity': ?constrainedMaximumCapacity,
      'doNotRunExtensionsOnOverprovisionedVMs':
          ?doNotRunExtensionsOnOverprovisionedVMs,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'hostGroup': ?hostGroup?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'orchestrationMode': ?orchestrationMode,
      'overprovision': ?overprovision,
      'plan': ?plan?.toMap(),
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'priorityMixPolicy': ?priorityMixPolicy?.toMap(),
      'provisioningState': ?provisioningState,
      'proximityPlacementGroup': ?proximityPlacementGroup?.toMap(),
      'resiliencyPolicy': ?resiliencyPolicy?.toMap(),
      'scaleInPolicy': ?scaleInPolicy?.toMap(),
      'scheduledEventsPolicy': ?scheduledEventsPolicy?.toMap(),
      'singlePlacementGroup': ?singlePlacementGroup,
      'sku': ?sku?.toMap(),
      'skuProfile': ?skuProfile?.toMap(),
      'spotRestorePolicy': ?spotRestorePolicy?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeCreated': ?timeCreated,
      'type': ?type,
      'uniqueId': ?uniqueId,
      'upgradePolicy': ?upgradePolicy?.toMap(),
      'virtualMachineProfile': ?virtualMachineProfile?.toMap(),
      'zonalPlatformFaultDomainAlignMode': ?zonalPlatformFaultDomainAlignMode,
      'zoneBalance': ?zoneBalance,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeNullableObject(
        map['additionalCapabilities'],
        AdditionalCapabilitiesResponse.fromMap,
      ),
      automaticRepairsPolicy: pulumi.decodeNullableObject(
        map['automaticRepairsPolicy'],
        AutomaticRepairsPolicyResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      constrainedMaximumCapacity: pulumi.decodeOptional(
        map['constrainedMaximumCapacity'],
        pulumi.decodeBool,
      ),
      doNotRunExtensionsOnOverprovisionedVMs: pulumi.decodeOptional(
        map['doNotRunExtensionsOnOverprovisionedVMs'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hostGroup: pulumi.decodeNullableObject(
        map['hostGroup'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        VirtualMachineScaleSetIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orchestrationMode: pulumi.decodeOptional(
        map['orchestrationMode'],
        pulumi.decodeString,
      ),
      overprovision: pulumi.decodeOptional(
        map['overprovision'],
        pulumi.decodeBool,
      ),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      platformFaultDomainCount: pulumi.decodeOptional(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      priorityMixPolicy: pulumi.decodeNullableObject(
        map['priorityMixPolicy'],
        PriorityMixPolicyResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      proximityPlacementGroup: pulumi.decodeNullableObject(
        map['proximityPlacementGroup'],
        SubResourceResponse.fromMap,
      ),
      resiliencyPolicy: pulumi.decodeNullableObject(
        map['resiliencyPolicy'],
        ResiliencyPolicyResponse.fromMap,
      ),
      scaleInPolicy: pulumi.decodeNullableObject(
        map['scaleInPolicy'],
        ScaleInPolicyResponse.fromMap,
      ),
      scheduledEventsPolicy: pulumi.decodeNullableObject(
        map['scheduledEventsPolicy'],
        ScheduledEventsPolicyResponse.fromMap,
      ),
      singlePlacementGroup: pulumi.decodeOptional(
        map['singlePlacementGroup'],
        pulumi.decodeBool,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      skuProfile: pulumi.decodeNullableObject(
        map['skuProfile'],
        SkuProfileResponse.fromMap,
      ),
      spotRestorePolicy: pulumi.decodeNullableObject(
        map['spotRestorePolicy'],
        SpotRestorePolicyResponse.fromMap,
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
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
      upgradePolicy: pulumi.decodeNullableObject(
        map['upgradePolicy'],
        UpgradePolicyResponse.fromMap,
      ),
      virtualMachineProfile: pulumi.decodeNullableObject(
        map['virtualMachineProfile'],
        VirtualMachineScaleSetVMProfileResponse.fromMap,
      ),
      zonalPlatformFaultDomainAlignMode: pulumi.decodeOptional(
        map['zonalPlatformFaultDomainAlignMode'],
        pulumi.decodeString,
      ),
      zoneBalance: pulumi.decodeOptional(map['zoneBalance'], pulumi.decodeBool),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
