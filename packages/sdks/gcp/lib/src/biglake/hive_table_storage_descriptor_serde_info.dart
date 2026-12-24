// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HiveTableStorageDescriptorSerdeInfo({
  /// Description of the SerDe.
  final pulumi.Input<String?>? description,

  /// The fully qualified Java class name of the deserializer.
  final pulumi.Input<String?>? deserializerClass,

  /// Name of the SerDe, table name by default.
  required final pulumi.Input<String> name,

  /// Parameters of the SerDe.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The SerDe type.
  /// Possible values are: `SERDE_TYPE_UNSPECIFIED`, `HIVE`, `SCHEMA_REGISTRY`.
  final pulumi.Input<String?>? serdeType,

  /// The fully qualified Java class name of the serialization library.
  required final pulumi.Input<String> serializationLib,

  /// The fully qualified Java class name of the serializer.
  final pulumi.Input<String?>? serializerClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'deserializerClass': ?deserializerClass,
      'name': name,
      'parameters': ?parameters,
      'serdeType': ?serdeType,
      'serializationLib': serializationLib,
      'serializerClass': ?serializerClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deserializerClass: pulumi.decodeOptionalInput(
        map['deserializerClass'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serdeType: pulumi.decodeOptionalInput(
        map['serdeType'],
        pulumi.decodeString,
      ),
      serializationLib: pulumi.decodeInput(
        map['serializationLib'],
        pulumi.decodeString,
      ),
      serializerClass: pulumi.decodeOptionalInput(
        map['serializerClass'],
        pulumi.decodeString,
      ),
    );
  }
}
