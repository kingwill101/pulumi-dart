// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceUser({
  /// Sets the device identifier for the user-managed network connection.
  final pulumi.Input<String?>? dev,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dev': ?dev};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
    );
  }
}
