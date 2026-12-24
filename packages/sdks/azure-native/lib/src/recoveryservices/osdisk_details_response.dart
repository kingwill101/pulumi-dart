// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the OS Disk.
class const OSDiskDetailsResponse({
  /// The type of the OS on the VM.
  final pulumi.Input<String?>? osType,

  /// The id of the disk containing the OS.
  final pulumi.Input<String?>? osVhdId,

  /// The OS disk VHD name.
  final pulumi.Input<String?>? vhdName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osType': ?osType,
      'osVhdId': ?osVhdId,
      'vhdName': ?vhdName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      osVhdId: pulumi.decodeOptionalInput(map['osVhdId'], pulumi.decodeString),
      vhdName: pulumi.decodeOptionalInput(map['vhdName'], pulumi.decodeString),
    );
  }
}
