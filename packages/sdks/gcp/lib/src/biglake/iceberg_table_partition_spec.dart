// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iceberg_table_partition_spec_field.dart';

class const IcebergTablePartitionSpec({
  /// Structure is documented below.
  required final pulumi.Input<List<IcebergTablePartitionSpecField>> fields,

  /// (Output)
  /// The unique identifier of the partition spec.
  final pulumi.Input<int?>? specId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<IcebergTablePartitionSpecField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  IcebergTablePartitionSpecField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'specId': ?specId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          IcebergTablePartitionSpecField.fromMap,
        ),
      ),
      specId: pulumi.decodeOptionalInput(map['specId'], pulumi.decodeInt),
    );
  }
}
