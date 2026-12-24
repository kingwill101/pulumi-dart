// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_physical_table_map_relational_table_input_column.dart';

class const DataSetPhysicalTableMapRelationalTable({
  /// Catalog associated with the table.
  final pulumi.Input<String?>? catalog,

  /// ARN of the data source.
  required final pulumi.Input<String> dataSourceArn,

  /// Column schema of the table. See `inputColumns` Block below.
  required final pulumi.Input<
    List<DataSetPhysicalTableMapRelationalTableInputColumn>
  >
  inputColumns,

  /// Name of the relational table.
  required final pulumi.Input<String> name,

  /// Schema name. This name applies to certain relational database engines.
  final pulumi.Input<String?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog': ?catalog,
      'dataSourceArn': dataSourceArn,
      'inputColumns':
          pulumi.Input.mapInputValue<
            List<DataSetPhysicalTableMapRelationalTableInputColumn>,
            List<Map<String, dynamic>>
          >(
            inputColumns,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetPhysicalTableMapRelationalTableInputColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'schema': ?schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeOptionalInput(map['catalog'], pulumi.decodeString),
      dataSourceArn: pulumi.decodeInput(
        map['dataSourceArn'],
        pulumi.decodeString,
      ),
      inputColumns: pulumi.decodeInput(
        map['inputColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSetPhysicalTableMapRelationalTableInputColumn.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
    );
  }
}
