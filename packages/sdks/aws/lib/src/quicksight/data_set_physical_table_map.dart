// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_physical_table_map_custom_sql.dart';
import 'data_set_physical_table_map_relational_table.dart';
import 'data_set_physical_table_map_s3_source.dart';

class const DataSetPhysicalTableMap({
  /// Physical table type built from the results of the custom SQL query. See `customSql` Block below.
  final pulumi.Input<DataSetPhysicalTableMapCustomSql?>? customSql,

  /// Key of the physical table map.
  required final pulumi.Input<String> physicalTableMapId,

  /// Physical table type for relational data sources. See `relationalTable` Block below.
  final pulumi.Input<DataSetPhysicalTableMapRelationalTable?>? relationalTable,

  /// Physical table type for an S3 data source. See `s3Source` Block below.
  final pulumi.Input<DataSetPhysicalTableMapS3Source?>? s3Source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSql':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetPhysicalTableMapCustomSql,
            Map<String, dynamic>
          >(customSql, (value) => value.toMap()),
      'physicalTableMapId': physicalTableMapId,
      'relationalTable':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetPhysicalTableMapRelationalTable,
            Map<String, dynamic>
          >(relationalTable, (value) => value.toMap()),
      's3Source':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetPhysicalTableMapS3Source,
            Map<String, dynamic>
          >(s3Source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSql: pulumi.decodeOptionalObjectInput(
        map['customSql'],
        DataSetPhysicalTableMapCustomSql.fromMap,
      ),
      physicalTableMapId: pulumi.decodeInput(
        map['physicalTableMapId'],
        pulumi.decodeString,
      ),
      relationalTable: pulumi.decodeOptionalObjectInput(
        map['relationalTable'],
        DataSetPhysicalTableMapRelationalTable.fromMap,
      ),
      s3Source: pulumi.decodeOptionalObjectInput(
        map['s3Source'],
        DataSetPhysicalTableMapS3Source.fromMap,
      ),
    );
  }
}
