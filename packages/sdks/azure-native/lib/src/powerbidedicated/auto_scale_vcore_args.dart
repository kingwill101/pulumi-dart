// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_scale_vcore_sku.dart';

/// {@template pulumi_powerbidedicated_auto_scale_vcore_args_doc}
/// The set of arguments for AutoScaleVCore.
/// {@endtemplate}
/// {@macro pulumi_powerbidedicated_auto_scale_vcore_args_doc}
class const AutoScaleVCoreArgs({
  /// The maximum capacity of an auto scale v-core resource.
  final pulumi.Input<int?>? capacityLimit,

  /// The object ID of the capacity resource associated with the auto scale v-core resource.
  final pulumi.Input<String?>? capacityObjectId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the auto scale v-core resource.
  required final pulumi.Input<AutoScaleVCoreSku> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the auto scale v-core. It must be a minimum of 3 characters, and a maximum of 63.
  final pulumi.Input<String?>? vcoreName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityLimit': ?capacityLimit,
      'capacityObjectId': ?capacityObjectId,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku':
          pulumi.Input.mapInputValue<AutoScaleVCoreSku, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'vcoreName': ?vcoreName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityLimit: pulumi.decodeOptionalInput(
        map['capacityLimit'],
        pulumi.decodeInt,
      ),
      capacityObjectId: pulumi.decodeOptionalInput(
        map['capacityObjectId'],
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
      sku: pulumi.decodeObjectInput(map['sku'], AutoScaleVCoreSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vcoreName: pulumi.decodeOptionalInput(
        map['vcoreName'],
        pulumi.decodeString,
      ),
    );
  }
}
