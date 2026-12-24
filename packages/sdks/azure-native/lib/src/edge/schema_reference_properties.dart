// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema Reference Properties
class const SchemaReferenceProperties({
  /// Schema Id of schema reference
  required final pulumi.Input<String> schemaId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schemaId': schemaId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
    );
  }
}
