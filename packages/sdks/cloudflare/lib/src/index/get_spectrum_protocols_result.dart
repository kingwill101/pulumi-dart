// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpectrumProtocolsResult({
  /// The full name of the application protocol.
  required final pulumi.Input<String> description,

  /// The short name of the application protocol.
  required final pulumi.Input<String> name,

  /// The available listening ports for the given protocol.
  required final pulumi.Input<List<int>> ports,

  /// The transport layer protocol used by the application protocol
  required final pulumi.Input<String> transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'name': name,
      'ports': ports,
      'transport': transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      transport: pulumi.decodeInput(map['transport'], pulumi.decodeString),
    );
  }
}
