// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInputSourcePassthrough({
  /// Specifies the event device used in passthrough mode for the input device.
  required final pulumi.Input<String> evDev,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'evDev': evDev};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(evDev: pulumi.decodeInput(map['evDev'], pulumi.decodeString));
  }
}
