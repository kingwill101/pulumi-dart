// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_sku.dart';
import 'dedicated_capacity_administrators.dart';

/// {@template pulumi_powerbidedicated_capacity_details_args_doc}
/// The set of arguments for CapacityDetails.
/// {@endtemplate}
/// {@macro pulumi_powerbidedicated_capacity_details_args_doc}
class const CapacityDetailsArgs({
  /// A collection of Dedicated capacity administrators
  final pulumi.Input<DedicatedCapacityAdministrators?>? administration,

  /// The name of the dedicated capacity. It must be a minimum of 3 characters, and a maximum of 63.
  final pulumi.Input<String?>? dedicatedCapacityName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Specifies the generation of the Power BI Embedded capacity. If no value is specified, the default value 'Gen2' is used. [Learn More](https://docs.microsoft.com/power-bi/developer/embedded/power-bi-embedded-generation-2)
  final pulumi.Input<dynamic>? mode,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the PowerBI Dedicated capacity resource.
  required final pulumi.Input<CapacitySku> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administration':
          ?pulumi.Input.mapOptionalInputValue<
            DedicatedCapacityAdministrators,
            Map<String, dynamic>
          >(administration, (value) => value.toMap()),
      'dedicatedCapacityName': ?dedicatedCapacityName,
      'location': ?location,
      'mode': ?mode,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<CapacitySku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administration: pulumi.decodeOptionalObjectInput(
        map['administration'],
        DedicatedCapacityAdministrators.fromMap,
      ),
      dedicatedCapacityName: pulumi.decodeOptionalInput(
        map['dedicatedCapacityName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], CapacitySku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
