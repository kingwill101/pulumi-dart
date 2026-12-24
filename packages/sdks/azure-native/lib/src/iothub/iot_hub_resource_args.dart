// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_identity.dart';
import 'iot_hub_properties.dart';
import 'iot_hub_sku_info.dart';

/// {@template pulumi_iothub_iot_hub_resource_args_doc}
/// The set of arguments for IotHubResource.
/// {@endtemplate}
/// {@macro pulumi_iothub_iot_hub_resource_args_doc}
class const IotHubResourceArgs({
  /// The managed identities for the IotHub.
  final pulumi.Input<ArmIdentity?>? identity,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// IotHub properties
  final pulumi.Input<IotHubProperties?>? properties,

  /// The name of the resource group that contains the IoT hub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the IoT hub.
  final pulumi.Input<String?>? resourceName,

  /// IotHub SKU info
  required final pulumi.Input<IotHubSkuInfo> sku,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ArmIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            IotHubProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'sku': pulumi.Input.mapInputValue<IotHubSkuInfo, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ArmIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        IotHubProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], IotHubSkuInfo.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
