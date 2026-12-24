// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_client_types_item.dart';

/// {@template pulumi_cloudidentity_v1beta1_device_cloudidentity_v1beta1_args_doc}
/// The set of arguments for Device.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1beta1_device_cloudidentity_v1beta1_args_doc}
class const DeviceCloudidentityV1beta1Args({
  /// Asset tag of the device.
  final pulumi.Input<String?>? assetTag,

  /// List of the clients the device is reporting to.
  final pulumi.Input<List<DeviceClientTypesItem>?>? clientTypes,

  /// Optional. [Resource name](https://cloud.google.com/apis/design/resource_names) of the customer. If you're using this API for your own organization, use `customers/my_customer` If you're using this API to manage another organization, use `customers/{customer_id}`, where customer_id is the customer to whom the device belongs.
  final pulumi.Input<String?>? customer,

  /// Unique identifier for the device.
  final pulumi.Input<String?>? deviceId,

  /// Host name of the device.
  final pulumi.Input<String?>? hostname,

  /// Most recent time when device synced with this service.
  final pulumi.Input<String?>? lastSyncTime,

  /// Serial Number of device. Example: HT82V1A01076.
  final pulumi.Input<String?>? serialNumber,

  /// WiFi MAC addresses of device.
  final pulumi.Input<List<String>?>? wifiMacAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetTag': ?assetTag,
      'clientTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceClientTypesItem>,
            List<String>
          >(
            clientTypes,
            (value) => pulumi.Input.encodeList<DeviceClientTypesItem, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'customer': ?customer,
      'deviceId': ?deviceId,
      'hostname': ?hostname,
      'lastSyncTime': ?lastSyncTime,
      'serialNumber': ?serialNumber,
      'wifiMacAddresses': ?wifiMacAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetTag: pulumi.decodeOptionalInput(
        map['assetTag'],
        pulumi.decodeString,
      ),
      clientTypes: pulumi.decodeOptionalInput(
        map['clientTypes'],
        (value) =>
            pulumi.decodeEnumList(value, DeviceClientTypesItem.fromValue),
      ),
      customer: pulumi.decodeOptionalInput(
        map['customer'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeOptionalInput(
        map['deviceId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      lastSyncTime: pulumi.decodeOptionalInput(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      wifiMacAddresses: pulumi.decodeOptionalInput(
        map['wifiMacAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
