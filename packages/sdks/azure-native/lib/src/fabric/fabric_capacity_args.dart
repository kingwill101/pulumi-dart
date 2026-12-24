// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_administration.dart';
import 'rp_sku.dart';

/// {@template pulumi_fabric_fabric_capacity_args_doc}
/// The set of arguments for FabricCapacity.
/// {@endtemplate}
/// {@macro pulumi_fabric_fabric_capacity_args_doc}
class const FabricCapacityArgs({
  /// The capacity administration
  required final pulumi.Input<CapacityAdministration> administration,

  /// The name of the Microsoft Fabric capacity. It must be a minimum of 3 characters, and a maximum of 63.
  final pulumi.Input<String?>? capacityName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU details
  required final pulumi.Input<RpSku> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administration':
          pulumi.Input.mapInputValue<
            CapacityAdministration,
            Map<String, dynamic>
          >(administration, (value) => value.toMap()),
      'capacityName': ?capacityName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<RpSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administration: pulumi.decodeObjectInput(
        map['administration'],
        CapacityAdministration.fromMap,
      ),
      capacityName: pulumi.decodeOptionalInput(
        map['capacityName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], RpSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
