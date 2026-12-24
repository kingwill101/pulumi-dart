// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolSourceHost({
  /// Sets the name of the host where the storage source is located.
  required final pulumi.Input<String> name,

  /// Configures the port number to be used for connecting to the storage source on the host.
  final pulumi.Input<String?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
    );
  }
}
