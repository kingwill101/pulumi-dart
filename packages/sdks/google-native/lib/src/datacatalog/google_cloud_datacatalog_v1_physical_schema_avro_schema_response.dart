// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema in Avro JSON format.
class const GoogleCloudDatacatalogV1PhysicalSchemaAvroSchemaResponse({
  /// JSON source of the Avro schema.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(text: pulumi.decodeInput(map['text'], pulumi.decodeString));
  }
}
