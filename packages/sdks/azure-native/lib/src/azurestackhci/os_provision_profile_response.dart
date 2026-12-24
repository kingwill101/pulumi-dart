// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Operating system profile.
class OsProvisionProfileResponse {
  /// GPG Public Key used for package verification
  final pulumi.Input<String?>? gpgPubKey;

  /// Hash of the OS package downloaded
  final pulumi.Input<String?>? imageHash;

  /// Operation sub type of OS Provisioning
  final pulumi.Input<String?>? operationType;

  /// Location of the operating system image.
  final pulumi.Input<String?>? osImageLocation;

  /// Name of the operating system.
  final pulumi.Input<String?>? osName;

  /// Type of the operating system.
  final pulumi.Input<String?>? osType;

  /// Version of the operating system.
  final pulumi.Input<String?>? osVersion;

  /// Validated Solution Recipe version to be used for the job
  final pulumi.Input<String?>? vsrVersion;

  /// Creates a new [OsProvisionProfileResponse].
  /// [gpgPubKey] GPG Public Key used for package verification
  /// [imageHash] Hash of the OS package downloaded
  /// [operationType] Operation sub type of OS Provisioning
  /// [osImageLocation] Location of the operating system image.
  /// [osName] Name of the operating system.
  /// [osType] Type of the operating system.
  /// [osVersion] Version of the operating system.
  /// [vsrVersion] Validated Solution Recipe version to be used for the job
  new({
    this.gpgPubKey,
    this.imageHash,
    pulumi.Input<String?>? operationType,
    this.osImageLocation,
    this.osName,
    this.osType,
    this.osVersion,
    this.vsrVersion,
  }) : operationType = operationType ?? pulumi.Input.fromValue('Provision');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpgPubKey': ?gpgPubKey,
      'imageHash': ?imageHash,
      'operationType': ?operationType,
      'osImageLocation': ?osImageLocation,
      'osName': ?osName,
      'osType': ?osType,
      'osVersion': ?osVersion,
      'vsrVersion': ?vsrVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpgPubKey: pulumi.decodeOptionalInput(
        map['gpgPubKey'],
        pulumi.decodeString,
      ),
      imageHash: pulumi.decodeOptionalInput(
        map['imageHash'],
        pulumi.decodeString,
      ),
      operationType: pulumi.decodeOptionalInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      osImageLocation: pulumi.decodeOptionalInput(
        map['osImageLocation'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeOptionalInput(map['osName'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
      vsrVersion: pulumi.decodeOptionalInput(
        map['vsrVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
