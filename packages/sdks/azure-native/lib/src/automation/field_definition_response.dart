// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of the connection fields.
class const FieldDefinitionResponse({
  /// Gets or sets the isEncrypted flag of the connection field definition.
  final pulumi.Input<bool?>? isEncrypted,

  /// Gets or sets the isOptional flag of the connection field definition.
  final pulumi.Input<bool?>? isOptional,

  /// Gets or sets the type of the connection field definition.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEncrypted': ?isEncrypted,
      'isOptional': ?isOptional,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
