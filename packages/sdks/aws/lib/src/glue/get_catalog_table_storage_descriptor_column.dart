// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogTableStorageDescriptorColumn({
  /// Free-form text comment.
  required final pulumi.Input<String> comment,

  /// Name of the table.
  required final pulumi.Input<String> name,

  /// Map of initialization parameters for the SerDe, in key-value form.
  required final pulumi.Input<Map<String, String>> parameters,

  /// Datatype of data in the Column.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'name': name,
      'parameters': parameters,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
