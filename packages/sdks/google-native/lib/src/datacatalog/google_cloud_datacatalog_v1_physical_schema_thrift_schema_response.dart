// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema in Thrift format.
class const GoogleCloudDatacatalogV1PhysicalSchemaThriftSchemaResponse({
  /// Thrift IDL source of the schema.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(text: pulumi.decodeInput(map['text'], pulumi.decodeString));
  }
}
