// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_physical_table_map_custom_sql.dart';
import 'get_data_set_physical_table_map_relational_table.dart';
import 'get_data_set_physical_table_map_s3_source.dart';

class const GetDataSetPhysicalTableMap({
  required final pulumi.Input<List<GetDataSetPhysicalTableMapCustomSql>>
  customSqls,
  required final pulumi.Input<String> physicalTableMapId,
  required final pulumi.Input<List<GetDataSetPhysicalTableMapRelationalTable>>
  relationalTables,
  required final pulumi.Input<List<GetDataSetPhysicalTableMapS3Source>>
  s3Sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSqls':
          pulumi.Input.mapInputValue<
            List<GetDataSetPhysicalTableMapCustomSql>,
            List<Map<String, dynamic>>
          >(
            customSqls,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetPhysicalTableMapCustomSql,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'physicalTableMapId': physicalTableMapId,
      'relationalTables':
          pulumi.Input.mapInputValue<
            List<GetDataSetPhysicalTableMapRelationalTable>,
            List<Map<String, dynamic>>
          >(
            relationalTables,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetPhysicalTableMapRelationalTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      's3Sources':
          pulumi.Input.mapInputValue<
            List<GetDataSetPhysicalTableMapS3Source>,
            List<Map<String, dynamic>>
          >(
            s3Sources,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetPhysicalTableMapS3Source,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSqls: pulumi.decodeInput(
        map['customSqls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetPhysicalTableMapCustomSql.fromMap,
        ),
      ),
      physicalTableMapId: pulumi.decodeInput(
        map['physicalTableMapId'],
        pulumi.decodeString,
      ),
      relationalTables: pulumi.decodeInput(
        map['relationalTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetPhysicalTableMapRelationalTable.fromMap,
        ),
      ),
      s3Sources: pulumi.decodeInput(
        map['s3Sources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetPhysicalTableMapS3Source.fromMap,
        ),
      ),
    );
  }
}
