// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionTypeField({
  /// Whether to set the isEncrypted flag of the connection field definition.
  final pulumi.Input<bool?>? isEncrypted,

  /// Whether to set the isOptional flag of the connection field definition.
  final pulumi.Input<bool?>? isOptional,

  /// The name which should be used for this connection field definition.
  required final pulumi.Input<String> name,

  /// The type of the connection field definition.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEncrypted': ?isEncrypted,
      'isOptional': ?isOptional,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEncrypted: pulumi.decodeOptionalInput(
        map['isEncrypted'],
        pulumi.decodeBool,
      ),
      isOptional: pulumi.decodeOptionalInput(
        map['isOptional'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
