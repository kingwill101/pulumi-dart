// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevSubsysPciTeaming({
  /// Specifies if the teaming configuration is persistent across reboots.
  final pulumi.Input<String?>? persistent,

  /// Defines the type of teaming used for the PCI device.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'persistent': ?persistent, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistent: pulumi.decodeOptionalInput(
        map['persistent'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
