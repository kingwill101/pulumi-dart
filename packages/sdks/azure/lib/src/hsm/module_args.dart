// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'module_management_network_profile.dart';
import 'module_network_profile.dart';

/// {@template pulumi_hsm_module_module_args_doc}
/// The set of arguments for Module.
/// {@endtemplate}
/// {@macro pulumi_hsm_module_module_args_doc}
class const ModuleArgs({
  /// The Azure Region where the Dedicated Hardware Security Module should exist. Changing this forces a new Dedicated Hardware Security Module to be created.
  final pulumi.Input<String?>? location,

  /// A `managementNetworkProfile` block as defined below.
  ///
  /// &gt; **Note:** The `managementNetworkProfile` should not be specified when `skuName` is `SafeNet Luna Network HSM A790`.
  final pulumi.Input<ModuleManagementNetworkProfile?>? managementNetworkProfile,

  /// The name which should be used for this Dedicated Hardware Security Module. Changing this forces a new Dedicated Hardware Security Module to be created.
  final pulumi.Input<String?>? name,

  /// A `networkProfile` block as defined below.
  required final pulumi.Input<ModuleNetworkProfile> networkProfile,

  /// The name of the Resource Group where the Dedicated Hardware Security Module should exist. Changing this forces a new Dedicated Hardware Security Module to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU name of the dedicated hardware security module. Possible values are `payShield10K_LMK1_CPS60`,`payShield10K_LMK1_CPS250`,`payShield10K_LMK1_CPS2500`,`payShield10K_LMK2_CPS60`,`payShield10K_LMK2_CPS250`,`payShield10K_LMK2_CPS2500` and `SafeNet Luna Network HSM A790`. Changing this forces a new Dedicated Hardware Security Module to be created.
  required final pulumi.Input<String> skuName,

  /// The ID of the stamp. Possible values are `stamp1` or `stamp2`. Changing this forces a new Dedicated Hardware Security Module to be created.
  final pulumi.Input<String?>? stampId,

  /// A mapping of tags which should be assigned to the Dedicated Hardware Security Module.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies a list of Availability Zones in which this Dedicated Hardware Security Module should be located. Changing this forces a new Dedicated Hardware Security Module to be created.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managementNetworkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ModuleManagementNetworkProfile,
            Map<String, dynamic>
          >(managementNetworkProfile, (value) => value.toMap()),
      'name': ?name,
      'networkProfile':
          pulumi.Input.mapInputValue<
            ModuleNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'skuName': skuName,
      'stampId': ?stampId,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementNetworkProfile: pulumi.decodeOptionalObjectInput(
        map['managementNetworkProfile'],
        ModuleManagementNetworkProfile.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeObjectInput(
        map['networkProfile'],
        ModuleNetworkProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      stampId: pulumi.decodeOptionalInput(map['stampId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
