// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Table properties
class const DatabaseTableResponse({
  /// Indicates whether table is empty or not
  required final pulumi.Input<bool> hasRows,

  /// Schema-qualified name of the table
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hasRows': hasRows, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hasRows: pulumi.decodeInput(map['hasRows'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
