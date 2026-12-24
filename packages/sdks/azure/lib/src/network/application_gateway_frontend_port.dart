// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayFrontendPort({
  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The name of the Frontend Port.
  required final pulumi.Input<String> name,

  /// The port used for this Frontend Port.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': name, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
