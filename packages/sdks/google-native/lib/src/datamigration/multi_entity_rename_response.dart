// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options to configure rule type MultiEntityRename. The rule is used to rename multiple entities. The rule filter field can refer to one or more entities. The rule scope can be one of: Database, Schema, Table, Column, Constraint, Index, View, Function, Stored Procedure, Materialized View, Sequence, UDT
class const MultiEntityRenameResponse({
  /// Optional. The pattern used to generate the new entity's name. This pattern must include the characters '{name}', which will be replaced with the name of the original entity. For example, the pattern 't_{name}' for an entity name jobs would be converted to 't_jobs'. If unspecified, the default value for this field is '{name}'
  required final pulumi.Input<String> newNamePattern,

  /// Optional. Additional transformation that can be done on the source entity name before it is being used by the new_name_pattern, for example lower case. If no transformation is desired, use NO_TRANSFORMATION
  required final pulumi.Input<String> sourceNameTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newNamePattern': newNamePattern,
      'sourceNameTransformation': sourceNameTransformation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newNamePattern: pulumi.decodeInput(
        map['newNamePattern'],
        pulumi.decodeString,
      ),
      sourceNameTransformation: pulumi.decodeInput(
        map['sourceNameTransformation'],
        pulumi.decodeString,
      ),
    );
  }
}
