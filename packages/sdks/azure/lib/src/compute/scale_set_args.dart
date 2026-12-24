// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_set_boot_diagnostics.dart';
import 'scale_set_extension.dart';
import 'scale_set_identity.dart';
import 'scale_set_network_profile.dart';
import 'scale_set_os_profile.dart';
import 'scale_set_os_profile_linux_config.dart';
import 'scale_set_os_profile_secret.dart';
import 'scale_set_os_profile_windows_config.dart';
import 'scale_set_plan.dart';
import 'scale_set_rolling_upgrade_policy.dart';
import 'scale_set_sku.dart';
import 'scale_set_storage_profile_data_disk.dart';
import 'scale_set_storage_profile_image_reference.dart';
import 'scale_set_storage_profile_os_disk.dart';

/// {@template pulumi_compute_scale_set_scale_set_args_doc}
/// The set of arguments for ScaleSet.
/// {@endtemplate}
/// {@macro pulumi_compute_scale_set_scale_set_args_doc}
class const ScaleSetArgs({
  /// Automatic OS patches can be applied by Azure to your scaleset. This is particularly useful when `upgradePolicyMode` is set to `Rolling`. Defaults to `false`.
  final pulumi.Input<bool?>? automaticOsUpgrade,

  /// A `bootDiagnostics` block as referenced below.
  final pulumi.Input<ScaleSetBootDiagnostics?>? bootDiagnostics,

  /// Specifies the eviction policy for Virtual Machines in this Scale Set. Possible values are `Deallocate` and `Delete`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** `evictionPolicy` can only be set when `priority` is set to `Low`.
  final pulumi.Input<String?>? evictionPolicy,

  /// Can be specified multiple times to add extension profiles to the scale set. Each `extension` block supports the fields documented below.
  final pulumi.Input<List<ScaleSetExtension>?>? extensions,

  /// Specifies the identifier for the load balancer health probe. Required when using `Rolling` as your `upgradePolicyMode`.
  final pulumi.Input<String?>? healthProbeId,

  /// An `identity` block as defined below.
  final pulumi.Input<ScaleSetIdentity?>? identity,

  /// (Optional, when a Windows machine) Specifies the Windows OS license type. If supplied, the only allowed values are `Windows_Client` and `Windows_Server`.
  final pulumi.Input<String?>? licenseType,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the virtual machine scale set resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A collection of `networkProfile` blocks as documented below.
  required final pulumi.Input<List<ScaleSetNetworkProfile>> networkProfiles,

  /// A `osProfile` block as documented below.
  required final pulumi.Input<ScaleSetOsProfile> osProfile,

  /// A `osProfileLinuxConfig` block as documented below.
  final pulumi.Input<ScaleSetOsProfileLinuxConfig?>? osProfileLinuxConfig,

  /// A collection of `osProfileSecrets` blocks as documented below.
  final pulumi.Input<List<ScaleSetOsProfileSecret>?>? osProfileSecrets,

  /// A `osProfileWindowsConfig` block as documented below.
  final pulumi.Input<ScaleSetOsProfileWindowsConfig?>? osProfileWindowsConfig,

  /// Specifies whether the virtual machine scale set should be overprovisioned. Defaults to `true`.
  final pulumi.Input<bool?>? overprovision,

  /// A `plan` block as documented below.
  final pulumi.Input<ScaleSetPlan?>? plan,

  /// Specifies the priority for the Virtual Machines in the Scale Set. Possible values are `Low` and `Regular`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? priority,

  /// The ID of the Proximity Placement Group to which this Virtual Machine should be assigned. Changing this forces a new resource to be created
  final pulumi.Input<String?>? proximityPlacementGroupId,

  /// The name of the resource group in which to create the virtual machine scale set. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `rollingUpgradePolicy` block as defined below. This is only applicable when the `upgradePolicyMode` is `Rolling`.
  final pulumi.Input<ScaleSetRollingUpgradePolicy?>? rollingUpgradePolicy,

  /// Specifies whether the scale set is limited to a single placement group with a maximum size of 100 virtual machines. If set to false, managed disks must be used. Changing this forces a new resource to be created. See [documentation](https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-placement-groups) for more information. Defaults to `true`.
  final pulumi.Input<bool?>? singlePlacementGroup,

  /// A `sku` block as documented below.
  required final pulumi.Input<ScaleSetSku> sku,

  /// A `storageProfileDataDisk` block as documented below.
  final pulumi.Input<List<ScaleSetStorageProfileDataDisk>?>?
  storageProfileDataDisks,

  /// A `storageProfileImageReference` block as documented below.
  final pulumi.Input<ScaleSetStorageProfileImageReference?>?
  storageProfileImageReference,

  /// A `storageProfileOsDisk` block as documented below.
  required final pulumi.Input<ScaleSetStorageProfileOsDisk>
  storageProfileOsDisk,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the mode of an upgrade to virtual machines in the scale set. Possible values, `Rolling`, `Manual`, or `Automatic`. When choosing `Rolling`, you will need to set a health probe.
  required final pulumi.Input<String> upgradePolicyMode,

  /// A collection of availability zones to spread the Virtual Machines over. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** Availability Zones are [only supported in several regions at this time](https://docs.microsoft.com/azure/availability-zones/az-overview).
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticOsUpgrade': ?automaticOsUpgrade,
      'bootDiagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetBootDiagnostics,
            Map<String, dynamic>
          >(bootDiagnostics, (value) => value.toMap()),
      'evictionPolicy': ?evictionPolicy,
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleSetExtension>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthProbeId': ?healthProbeId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'location': ?location,
      'name': ?name,
      'networkProfiles':
          pulumi.Input.mapInputValue<
            List<ScaleSetNetworkProfile>,
            List<Map<String, dynamic>>
          >(
            networkProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetNetworkProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osProfile':
          pulumi.Input.mapInputValue<ScaleSetOsProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'osProfileLinuxConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetOsProfileLinuxConfig,
            Map<String, dynamic>
          >(osProfileLinuxConfig, (value) => value.toMap()),
      'osProfileSecrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleSetOsProfileSecret>,
            List<Map<String, dynamic>>
          >(
            osProfileSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetOsProfileSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osProfileWindowsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetOsProfileWindowsConfig,
            Map<String, dynamic>
          >(osProfileWindowsConfig, (value) => value.toMap()),
      'overprovision': ?overprovision,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'priority': ?priority,
      'proximityPlacementGroupId': ?proximityPlacementGroupId,
      'resourceGroupName': resourceGroupName,
      'rollingUpgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetRollingUpgradePolicy,
            Map<String, dynamic>
          >(rollingUpgradePolicy, (value) => value.toMap()),
      'singlePlacementGroup': ?singlePlacementGroup,
      'sku': pulumi.Input.mapInputValue<ScaleSetSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'storageProfileDataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleSetStorageProfileDataDisk>,
            List<Map<String, dynamic>>
          >(
            storageProfileDataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetStorageProfileDataDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageProfileImageReference':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetStorageProfileImageReference,
            Map<String, dynamic>
          >(storageProfileImageReference, (value) => value.toMap()),
      'storageProfileOsDisk':
          pulumi.Input.mapInputValue<
            ScaleSetStorageProfileOsDisk,
            Map<String, dynamic>
          >(storageProfileOsDisk, (value) => value.toMap()),
      'tags': ?tags,
      'upgradePolicyMode': upgradePolicyMode,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticOsUpgrade: pulumi.decodeOptionalInput(
        map['automaticOsUpgrade'],
        pulumi.decodeBool,
      ),
      bootDiagnostics: pulumi.decodeOptionalObjectInput(
        map['bootDiagnostics'],
        ScaleSetBootDiagnostics.fromMap,
      ),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(value, ScaleSetExtension.fromMap),
      ),
      healthProbeId: pulumi.decodeOptionalInput(
        map['healthProbeId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ScaleSetIdentity.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkProfiles: pulumi.decodeInput(
        map['networkProfiles'],
        (value) =>
            pulumi.decodeObjectList(value, ScaleSetNetworkProfile.fromMap),
      ),
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        ScaleSetOsProfile.fromMap,
      ),
      osProfileLinuxConfig: pulumi.decodeOptionalObjectInput(
        map['osProfileLinuxConfig'],
        ScaleSetOsProfileLinuxConfig.fromMap,
      ),
      osProfileSecrets: pulumi.decodeOptionalInput(
        map['osProfileSecrets'],
        (value) =>
            pulumi.decodeObjectList(value, ScaleSetOsProfileSecret.fromMap),
      ),
      osProfileWindowsConfig: pulumi.decodeOptionalObjectInput(
        map['osProfileWindowsConfig'],
        ScaleSetOsProfileWindowsConfig.fromMap,
      ),
      overprovision: pulumi.decodeOptionalInput(
        map['overprovision'],
        pulumi.decodeBool,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], ScaleSetPlan.fromMap),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeString,
      ),
      proximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['proximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rollingUpgradePolicy: pulumi.decodeOptionalObjectInput(
        map['rollingUpgradePolicy'],
        ScaleSetRollingUpgradePolicy.fromMap,
      ),
      singlePlacementGroup: pulumi.decodeOptionalInput(
        map['singlePlacementGroup'],
        pulumi.decodeBool,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], ScaleSetSku.fromMap),
      storageProfileDataDisks: pulumi.decodeOptionalInput(
        map['storageProfileDataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          ScaleSetStorageProfileDataDisk.fromMap,
        ),
      ),
      storageProfileImageReference: pulumi.decodeOptionalObjectInput(
        map['storageProfileImageReference'],
        ScaleSetStorageProfileImageReference.fromMap,
      ),
      storageProfileOsDisk: pulumi.decodeObjectInput(
        map['storageProfileOsDisk'],
        ScaleSetStorageProfileOsDisk.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradePolicyMode: pulumi.decodeInput(
        map['upgradePolicyMode'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
