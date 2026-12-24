// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_device_property.dart';

/// Input properties used for looking up and filtering Device resources.
class const DeviceState({
  /// A `deviceProperties` block as defined below.
  final pulumi.Input<List<DeviceDeviceProperty>?>? deviceProperties,

  /// The Azure Region where the Databox Edge Device should exist. Changing this forces a new Databox Edge Device to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Databox Edge Device. Changing this forces a new Databox Edge Device to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Databox Edge Device should exist. Changing this forces a new Databox Edge Device to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The `skuName` is comprised of two segments separated by a hyphen (e.g. `TEA_1Node_UPS_Heater-Standard`). The first segment of the `skuName` defines the `name` of the SKU, possible values are `Gateway`, `EdgeMR_Mini`, `EdgeP_Base`, `EdgeP_High`, `EdgePR_Base`, `EdgePR_Base_UPS`, `GPU`, `RCA_Large`, `RCA_Small`, `RDC`, `TCA_Large`, `TCA_Small`, `TDC`, `TEA_1Node`, `TEA_1Node_UPS`, `TEA_1Node_Heater`, `TEA_1Node_UPS_Heater`, `TEA_4Node_Heater`, `TEA_4Node_UPS_Heater` or `TMA`. The second segment defines the `tier` of the `skuName`, possible values are `Standard`. For more information see the product documentation. Changing this forces a new Databox Edge Device to be created.
  final pulumi.Input<String?>? skuName,

  /// A mapping of tags which should be assigned to the Databox Edge Device.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceDeviceProperty>,
            List<Map<String, dynamic>>
          >(
            deviceProperties,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceDeviceProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceProperties: pulumi.decodeOptionalInput(
        map['deviceProperties'],
        (value) => pulumi.decodeObjectList(value, DeviceDeviceProperty.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
