// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableExternalCatalogTableOptionsStorageDescriptorSerdeInfo({
  /// Name of the SerDe. The maximum length is 256 characters.
  final pulumi.Input<String?>? name,

  /// Key-value pairs that define the initialization
  /// parameters for the serialization library. Maximum size 10 Kib.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Specifies a fully-qualified class name of
  /// the serialization library that is responsible for the translation of data
  /// between table representation and the underlying low-level input and output
  /// format structures. The maximum length is 256 characters.
  required final pulumi.Input<String> serializationLibrary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'parameters': ?parameters,
      'serializationLibrary': serializationLibrary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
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
