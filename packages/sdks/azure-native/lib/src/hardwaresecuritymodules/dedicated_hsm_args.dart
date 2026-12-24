// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_profile.dart';
import 'sku.dart';

/// {@template pulumi_hardwaresecuritymodules_dedicated_hsm_args_doc}
/// The set of arguments for DedicatedHsm.
/// {@endtemplate}
/// {@macro pulumi_hardwaresecuritymodules_dedicated_hsm_args_doc}
class const DedicatedHsmArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Specifies the management network interfaces of the dedicated hsm.
  final pulumi.Input<NetworkProfile?>? managementNetworkProfile,

  /// Name of the dedicated Hsm
  final pulumi.Input<String?>? name,

  /// Specifies the network interfaces of the dedicated hsm.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SKU details
  required final pulumi.Input<Sku> sku,

  /// This field will be used when RP does not support Availability zones.
  final pulumi.Input<String?>? stampId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Dedicated Hsm zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managementNetworkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(managementNetworkProfile, (value) => value.toMap()),
      'name': ?name,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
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
        NetworkProfile.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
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
