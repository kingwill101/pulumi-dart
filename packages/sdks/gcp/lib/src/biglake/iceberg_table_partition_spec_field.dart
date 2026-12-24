// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergTablePartitionSpecField({
  /// (Output)
  /// The unique identifier of the partition field.
  final pulumi.Input<int?>? fieldId,

  /// The name of the partition field.
  required final pulumi.Input<String> name,

  /// The source field ID for the sort field.
  required final pulumi.Input<int> sourceId,

  /// The transform to apply to the source field.
  required final pulumi.Input<String> transform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldId': ?fieldId,
      'name': name,
      'sourceId': sourceId,
      'transform': transform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldId: pulumi.decodeOptionalInput(map['fieldId'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeInt),
      transform: pulumi.decodeInput(map['transform'], pulumi.decodeString),
    );
  }
}
