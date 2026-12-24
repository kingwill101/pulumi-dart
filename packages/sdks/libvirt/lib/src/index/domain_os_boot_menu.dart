// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainOsBootMenu({
  /// Enables or disables the boot menu for user selection during startup.
  final pulumi.Input<String?>? enable,

  /// Sets the amount of time the boot menu remains visible before booting the default device.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': ?enable, 'timeout': ?timeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
