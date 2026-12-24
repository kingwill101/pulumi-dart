// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleScheduledEntityMappingFieldMapping({
  /// The column name to be mapped to the identifier.
  required final pulumi.Input<String> columnName,

  /// The identifier of the entity.
  required final pulumi.Input<String> identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'identifier': identifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
    );
  }
}
