// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_v1_device_args_doc}
/// The set of arguments for Device.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1_device_args_doc}
class const DeviceArgs({
  /// Asset tag of the device.
  final pulumi.Input<String?>? assetTag,

  /// Optional. [Resource name](https://cloud.google.com/apis/design/resource_names) of the customer. If you're using this API for your own organization, use `customers/my_customer` If you're using this API to manage another organization, use `customers/{customer}`, where customer is the customer to whom the device belongs.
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
