// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The hardware profile.
class const HardwareProfileResponse({
  /// The size of the VM
  final pulumi.Input<String?>? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vmSize': ?vmSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
