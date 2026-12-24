// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputPartitionSpecField({
  /// Unique identifier assigned to this partition field within the Iceberg table's partition specification.
  final pulumi.Input<int?>? fieldId,

  /// Name of the table. For Hive compatibility, this must be entirely lowercase.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> name,
  required final pulumi.Input<int> sourceId,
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
