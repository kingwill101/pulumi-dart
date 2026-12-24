// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OS configurations for HCI device.
class const OsProfileResponse({
  /// Version of assembly present on device
  required final pulumi.Input<String> assemblyVersion,

  /// OS Base Image Version
  required final pulumi.Input<String> baseImageVersion,

  /// The boot type of the device. e.g. UEFI, Legacy etc
  required final pulumi.Input<String> bootType,

  /// OS Build Number
  required final pulumi.Input<String> buildNumber,

  /// OS Image Version
  required final pulumi.Input<String> imageVersion,

  /// OS SKU (e.g., “ Microsoft Azure Linux ROE“, “Azure Stack HCI", "Microsoft Azure Linux 3.0")
  required final pulumi.Input<String> osSku,

  /// OS type (“windows", “linux”)
  required final pulumi.Input<String> osType,

  /// OS Version
  required final pulumi.Input<String> osVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assemblyVersion': assemblyVersion,
      'baseImageVersion': baseImageVersion,
      'bootType': bootType,
      'buildNumber': buildNumber,
      'imageVersion': imageVersion,
      'osSku': osSku,
      'osType': osType,
      'osVersion': osVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assemblyVersion: pulumi.decodeInput(
        map['assemblyVersion'],
        pulumi.decodeString,
      ),
      baseImageVersion: pulumi.decodeInput(
        map['baseImageVersion'],
        pulumi.decodeString,
      ),
      bootType: pulumi.decodeInput(map['bootType'], pulumi.decodeString),
      buildNumber: pulumi.decodeInput(map['buildNumber'], pulumi.decodeString),
      imageVersion: pulumi.decodeInput(
        map['imageVersion'],
        pulumi.decodeString,
      ),
      osSku: pulumi.decodeInput(map['osSku'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      osVersion: pulumi.decodeInput(map['osVersion'], pulumi.decodeString),
    );
  }
}
