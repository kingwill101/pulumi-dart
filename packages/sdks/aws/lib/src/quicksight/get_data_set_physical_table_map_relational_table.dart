// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_physical_table_map_relational_table_input_column.dart';

class const GetDataSetPhysicalTableMapRelationalTable({
  required final pulumi.Input<String> catalog,
  required final pulumi.Input<String> dataSourceArn,
  required final pulumi.Input<
    List<GetDataSetPhysicalTableMapRelationalTableInputColumn>
  >
  inputColumns,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog': catalog,
      'dataSourceArn': dataSourceArn,
      'inputColumns':
          pulumi.Input.mapInputValue<
            List<GetDataSetPhysicalTableMapRelationalTableInputColumn>,
            List<Map<String, dynamic>>
          >(
            inputColumns,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetPhysicalTableMapRelationalTableInputColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeInput(map['catalog'], pulumi.decodeString),
      dataSourceArn: pulumi.decodeInput(
        map['dataSourceArn'],
        pulumi.decodeString,
      ),
      inputColumns: pulumi.decodeInput(
        map['inputColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetPhysicalTableMapRelationalTableInputColumn.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
