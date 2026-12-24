// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupNamedPort({
  /// The name which the port will be mapped to.
  required final pulumi.Input<String> name,

  /// The port number to map the name to.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
