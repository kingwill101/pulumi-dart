// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogTableStorageDescriptorSerDeInfo({
  /// Name of the table.
  required final pulumi.Input<String> name,

  /// Map of initialization parameters for the SerDe, in key-value form.
  required final pulumi.Input<Map<String, String>> parameters,

  /// Usually the class that implements the SerDe. An example is `org.apache.hadoop.hive.serde2.columnar.ColumnarSerDe`.
  required final pulumi.Input<String> serializationLibrary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters': parameters,
      'serializationLibrary': serializationLibrary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serializationLibrary: pulumi.decodeInput(
        map['serializationLibrary'],
        pulumi.decodeString,
      ),
    );
  }
}
