// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a network port.
class const PortResponse({
  /// Backend port of the target virtual machine.
  final pulumi.Input<int?>? backendPort,

  /// Protocol type of the port.
  final pulumi.Input<String?>? transportProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': ?backendPort,
      'transportProtocol': ?transportProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeOptionalInput(
        map['backendPort'],
        pulumi.decodeInt,
      ),
      transportProtocol: pulumi.decodeOptionalInput(
        map['transportProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
