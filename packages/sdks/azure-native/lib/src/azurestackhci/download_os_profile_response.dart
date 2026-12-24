// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Operating system profile.
class const DownloadOsProfileResponse({
  /// GPG Public Key used for package verification
  final pulumi.Input<String?>? gpgPubKey,

  /// Hash of the OS package downloaded
  final pulumi.Input<String?>? imageHash,

  /// Location of the operating system image.
  final pulumi.Input<String?>? osImageLocation,

  /// Name of the operating system.
  final pulumi.Input<String?>? osName,

  /// Type of the operating system.
  final pulumi.Input<String?>? osType,

  /// Version of the operating system.
  final pulumi.Input<String?>? osVersion,

  /// Validated Solution Recipe version to be used for the job
  final pulumi.Input<String?>? vsrVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpgPubKey': ?gpgPubKey,
      'imageHash': ?imageHash,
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
