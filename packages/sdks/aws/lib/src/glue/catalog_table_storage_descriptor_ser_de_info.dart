// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableStorageDescriptorSerDeInfo({
  /// Name of the SerDe.
  final pulumi.Input<String?>? name,

  /// Map of initialization parameters for the SerDe, in key-value form.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Usually the class that implements the SerDe. An example is `org.apache.hadoop.hive.serde2.columnar.ColumnarSerDe`.
  final pulumi.Input<String?>? serializationLibrary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'parameters': ?parameters,
      'serializationLibrary': ?serializationLibrary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serializationLibrary: pulumi.decodeOptionalInput(
        map['serializationLibrary'],
        pulumi.decodeString,
      ),
    );
  }
}
