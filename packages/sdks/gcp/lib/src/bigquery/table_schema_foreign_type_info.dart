// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableSchemaForeignTypeInfo({
  /// Specifies the system which defines the foreign data
  /// type.
  required final pulumi.Input<String> typeSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'typeSystem': typeSystem};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      typeSystem: pulumi.decodeInput(map['typeSystem'], pulumi.decodeString),
    );
  }
}
