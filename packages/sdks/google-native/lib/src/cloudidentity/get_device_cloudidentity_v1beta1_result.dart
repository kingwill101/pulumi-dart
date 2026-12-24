// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_attributes_response.dart';
import 'endpoint_verification_specific_attributes_response.dart';

/// Result data returned by getDevice.
class const GetDeviceCloudidentityV1beta1Result({
  /// Attributes specific to Android devices.
  final AndroidAttributesResponse? androidSpecificAttributes,

  /// Asset tag of the device.
  final String? assetTag,

  /// Baseband version of the device.
  final String? basebandVersion,

  /// Device bootloader version. Example: 0.6.7.
  final String? bootloaderVersion,

  /// Device brand. Example: Samsung.
  final String? brand,

  /// Build number of the device.
  final String? buildNumber,

  /// List of the clients the device is reporting to.
  final List<String>? clientTypes,

  /// Represents whether the Device is compromised.
  final String? compromisedState,

  /// When the Company-Owned device was imported. This field is empty for BYOD devices.
  final String? createTime,

  /// Unique identifier for the device.
  final String? deviceId,

  /// Type of device.
  final String? deviceType,

  /// Whether developer options is enabled on device.
  final bool? enabledDeveloperOptions,

  /// Whether USB debugging is enabled on device.
  final bool? enabledUsbDebugging,

  /// Device encryption state.
  final String? encryptionState,

  /// Attributes specific to Endpoint Verification devices.
  final EndpointVerificationSpecificAttributesResponse?
  endpointVerificationSpecificAttributes,

  /// Host name of the device.
  final String? hostname,

  /// IMEI number of device if GSM device; empty otherwise.
  final String? imei,

  /// Kernel version of the device.
  final String? kernelVersion,

  /// Most recent time when device synced with this service.
  final String? lastSyncTime,

  /// Management state of the device
  final String? managementState,

  /// Device manufacturer. Example: Motorola.
  final String? manufacturer,

  /// MEID number of device if CDMA device; empty otherwise.
  final String? meid,

  /// Model name of device. Example: Pixel 3.
  final String? model,

  /// [Resource name](https://cloud.google.com/apis/design/resource_names) of the Device in format: `devices/{device_id}`, where device_id is the unique id assigned to the Device.
  final String? name,

  /// Mobile or network operator of device, if available.
  final String? networkOperator,

  /// OS version of the device. Example: Android 8.1.0.
  final String? osVersion,

  /// Domain name for Google accounts on device. Type for other accounts on device. On Android, will only be populated if |ownership_privilege| is |PROFILE_OWNER| or |DEVICE_OWNER|. Does not include the account signed in to the device policy app if that account's domain has only one account. Examples: "com.example", "xyz.com".
  final List<String>? otherAccounts,

  /// Whether the device is owned by the company or an individual
  final String? ownerType,

  /// OS release version. Example: 6.0.
  final String? releaseVersion,

  /// OS security patch update time on device.
  final String? securityPatchTime,

  /// Serial Number of device. Example: HT82V1A01076.
  final String? serialNumber,

  /// WiFi MAC addresses of device.
  final List<String>? wifiMacAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidSpecificAttributes': ?androidSpecificAttributes?.toMap(),
      'assetTag': ?assetTag,
      'basebandVersion': ?basebandVersion,
      'bootloaderVersion': ?bootloaderVersion,
      'brand': ?brand,
      'buildNumber': ?buildNumber,
      'clientTypes': ?clientTypes,
      'compromisedState': ?compromisedState,
      'createTime': ?createTime,
      'deviceId': ?deviceId,
      'deviceType': ?deviceType,
      'enabledDeveloperOptions': ?enabledDeveloperOptions,
      'enabledUsbDebugging': ?enabledUsbDebugging,
      'encryptionState': ?encryptionState,
      'endpointVerificationSpecificAttributes':
          ?endpointVerificationSpecificAttributes?.toMap(),
      'hostname': ?hostname,
      'imei': ?imei,
      'kernelVersion': ?kernelVersion,
      'lastSyncTime': ?lastSyncTime,
      'managementState': ?managementState,
      'manufacturer': ?manufacturer,
      'meid': ?meid,
      'model': ?model,
      'name': ?name,
      'networkOperator': ?networkOperator,
      'osVersion': ?osVersion,
      'otherAccounts': ?otherAccounts,
      'ownerType': ?ownerType,
      'releaseVersion': ?releaseVersion,
      'securityPatchTime': ?securityPatchTime,
      'serialNumber': ?serialNumber,
      'wifiMacAddresses': ?wifiMacAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidSpecificAttributes: pulumi.decodeNullableObject(
        map['androidSpecificAttributes'],
        AndroidAttributesResponse.fromMap,
      ),
      assetTag: pulumi.decodeOptional(map['assetTag'], pulumi.decodeString),
      basebandVersion: pulumi.decodeOptional(
        map['basebandVersion'],
        pulumi.decodeString,
      ),
      bootloaderVersion: pulumi.decodeOptional(
        map['bootloaderVersion'],
        pulumi.decodeString,
      ),
      brand: pulumi.decodeOptional(map['brand'], pulumi.decodeString),
      buildNumber: pulumi.decodeOptional(
        map['buildNumber'],
        pulumi.decodeString,
      ),
      clientTypes: pulumi.decodeOptional(
        map['clientTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      compromisedState: pulumi.decodeOptional(
        map['compromisedState'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deviceId: pulumi.decodeOptional(map['deviceId'], pulumi.decodeString),
      deviceType: pulumi.decodeOptional(map['deviceType'], pulumi.decodeString),
      enabledDeveloperOptions: pulumi.decodeOptional(
        map['enabledDeveloperOptions'],
        pulumi.decodeBool,
      ),
      enabledUsbDebugging: pulumi.decodeOptional(
        map['enabledUsbDebugging'],
        pulumi.decodeBool,
      ),
      encryptionState: pulumi.decodeOptional(
        map['encryptionState'],
        pulumi.decodeString,
      ),
      endpointVerificationSpecificAttributes: pulumi.decodeNullableObject(
        map['endpointVerificationSpecificAttributes'],
        EndpointVerificationSpecificAttributesResponse.fromMap,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      imei: pulumi.decodeOptional(map['imei'], pulumi.decodeString),
      kernelVersion: pulumi.decodeOptional(
        map['kernelVersion'],
        pulumi.decodeString,
      ),
      lastSyncTime: pulumi.decodeOptional(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      managementState: pulumi.decodeOptional(
        map['managementState'],
        pulumi.decodeString,
      ),
      manufacturer: pulumi.decodeOptional(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      meid: pulumi.decodeOptional(map['meid'], pulumi.decodeString),
      model: pulumi.decodeOptional(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkOperator: pulumi.decodeOptional(
        map['networkOperator'],
        pulumi.decodeString,
      ),
      osVersion: pulumi.decodeOptional(map['osVersion'], pulumi.decodeString),
      otherAccounts: pulumi.decodeOptional(
        map['otherAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ownerType: pulumi.decodeOptional(map['ownerType'], pulumi.decodeString),
      releaseVersion: pulumi.decodeOptional(
        map['releaseVersion'],
        pulumi.decodeString,
      ),
      securityPatchTime: pulumi.decodeOptional(
        map['securityPatchTime'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      wifiMacAddresses: pulumi.decodeOptional(
        map['wifiMacAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
