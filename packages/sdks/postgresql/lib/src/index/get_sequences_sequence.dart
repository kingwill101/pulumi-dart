// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSequencesSequence({
  /// The sequence's data type as defined in ``information_schema.sequences``.
  required final pulumi.Input<String> dataType,

  /// The sequence name.
  required final pulumi.Input<String> objectName,

  /// The parent schema.
  required final pulumi.Input<String> schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'objectName': objectName,
      'schemaName': schemaName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      objectName: pulumi.decodeInput(map['objectName'], pulumi.decodeString),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
    );
  }
}
