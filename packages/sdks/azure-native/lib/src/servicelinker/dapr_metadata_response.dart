// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The dapr component metadata.
class const DaprMetadataResponse({
  /// The description of the metadata, returned from configuration api
  final pulumi.Input<String?>? description,

  /// Metadata property name.
  final pulumi.Input<String?>? name,

  /// The value indicating whether the metadata is required or not
  final pulumi.Input<String?>? required,

  /// The secret name where dapr could get value
  final pulumi.Input<String?>? secretRef,

  /// Metadata property value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'required': ?required,
      'secretRef': ?secretRef,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(
        map['required'],
        pulumi.decodeString,
      ),
      secretRef: pulumi.decodeOptionalInput(
        map['secretRef'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
