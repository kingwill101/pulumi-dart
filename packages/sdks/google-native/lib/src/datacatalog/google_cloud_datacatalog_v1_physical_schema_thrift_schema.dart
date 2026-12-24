// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema in Thrift format.
class const GoogleCloudDatacatalogV1PhysicalSchemaThriftSchema({
  /// Thrift IDL source of the schema.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'text': ?text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
