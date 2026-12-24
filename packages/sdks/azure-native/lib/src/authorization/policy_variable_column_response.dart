// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The variable column.
class const PolicyVariableColumnResponse({
  /// The name of this policy variable column.
  required final pulumi.Input<String> columnName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'columnName': columnName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
    );
  }
}
