// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VirtualMfaDevice resources.
class const VirtualMfaDeviceState({
  /// ARN, which is also the serial number, of the virtual MFA device.
  final pulumi.Input<String?>? arn,

  /// Base32 seed defined as specified in [RFC3548](https://tools.ietf.org/html/rfc3548.txt). The `base32StringSeed` is base64-encoded.
  final pulumi.Input<String?>? base32StringSeed,

  /// Date and time when the virtual MFA device was enabled.
  final pulumi.Input<String?>? enableDate,

  /// Path for the virtual MFA device.
  final pulumi.Input<String?>? path,

  /// QR code PNG image that encodes `otpauth://totp/$virtualMFADeviceName@$AccountName?secret=$Base32String` where `$virtualMFADeviceName` is one of the create call arguments. `AccountName` is the user name if set (otherwise, the account ID), and `Base32String` is the seed in base32 format.
  final pulumi.Input<String?>? qrCodePng,

  /// Serial number associated with the virtual MFA device.
  final pulumi.Input<String?>? serialNumber,

  /// Map of resource tags for the virtual MFA device. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Name of the IAM user associated with this virtual MFA device.
  final pulumi.Input<String?>? userName,

  /// Name of the virtual MFA device. Use with path to uniquely identify a virtual MFA device.
  final pulumi.Input<String?>? virtualMfaDeviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'base32StringSeed': ?base32StringSeed,
      'enableDate': ?enableDate,
      'path': ?path,
      'qrCodePng': ?qrCodePng,
      'serialNumber': ?serialNumber,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userName': ?userName,
      'virtualMfaDeviceName': ?virtualMfaDeviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      base32StringSeed: pulumi.decodeOptionalInput(
        map['base32StringSeed'],
        pulumi.decodeString,
      ),
      enableDate: pulumi.decodeOptionalInput(
        map['enableDate'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      qrCodePng: pulumi.decodeOptionalInput(
        map['qrCodePng'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
      virtualMfaDeviceName: pulumi.decodeOptionalInput(
        map['virtualMfaDeviceName'],
        pulumi.decodeString,
      ),
    );
  }
}
