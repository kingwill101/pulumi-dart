// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The port exposed on the container instance.
class const ContainerPort({
  /// The port number exposed within the container group.
  required final pulumi.Input<int> port,

  /// The protocol associated with the port.
  final pulumi.Input<dynamic>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port, 'protocol': ?protocol};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
    );
  }
}
