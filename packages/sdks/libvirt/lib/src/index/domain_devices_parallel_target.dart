// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesParallelTarget({
  /// Specifies the port number for the target parallel device, determining its connection point.
  final pulumi.Input<double?>? port,

  /// Sets the type attribute for the target parallel device, defining its interface specifications.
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
