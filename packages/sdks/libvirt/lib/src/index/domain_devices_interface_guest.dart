// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceGuest({
  /// Indicates the actual guest device identifier.
  final pulumi.Input<String?>? actual,

  /// Sets the device identifier for the guest network interface.
  final pulumi.Input<String?>? dev,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actual': ?actual, 'dev': ?dev};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actual: pulumi.decodeOptionalInput(map['actual'], pulumi.decodeString),
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
    );
  }
}
