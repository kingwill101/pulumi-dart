// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_registry_ref.dart';

/// The properties of the Instance resource.
class const InstanceProperties({
  /// Detailed description of the Instance.
  final pulumi.Input<String?>? description,

  /// The reference to the Schema Registry for this AIO Instance.
  required final pulumi.Input<SchemaRegistryRef> schemaRegistryRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'schemaRegistryRef':
          pulumi.Input.mapInputValue<SchemaRegistryRef, Map<String, dynamic>>(
            schemaRegistryRef,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      schemaRegistryRef: pulumi.decodeObjectInput(
        map['schemaRegistryRef'],
        SchemaRegistryRef.fromMap,
      ),
    );
  }
}
