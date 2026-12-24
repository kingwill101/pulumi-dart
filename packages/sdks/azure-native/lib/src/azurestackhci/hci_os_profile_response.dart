// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OS configurations for HCI device.
class const HciOsProfileResponse({
  /// Version of assembly present on device
  required final pulumi.Input<String> assemblyVersion,

  /// The boot type of the device. e.g. UEFI, Legacy etc
  required final pulumi.Input<String> bootType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assemblyVersion': assemblyVersion,
      'bootType': bootType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assemblyVersion: pulumi.decodeInput(
        map['assemblyVersion'],
        pulumi.decodeString,
      ),
      bootType: pulumi.decodeInput(map['bootType'], pulumi.decodeString),
    );
  }
}
