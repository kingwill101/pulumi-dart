// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesConsoleTarget({
  /// Sets the port number used for the console target.
  final pulumi.Input<double?>? port,

  /// Specifies the type of the console target.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': ?port, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
