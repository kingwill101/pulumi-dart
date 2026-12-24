// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dapr component metadata.
class const DaprMetadataResponse({
  /// Metadata property name.
  final pulumi.Input<String?>? name,

  /// Name of the Dapr Component secret from which to pull the metadata property value.
  final pulumi.Input<String?>? secretRef,

  /// Metadata property value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'secretRef': ?secretRef,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretRef: pulumi.decodeOptionalInput(
        map['secretRef'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
