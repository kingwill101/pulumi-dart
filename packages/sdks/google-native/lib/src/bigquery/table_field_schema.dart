// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_field_schema_categories.dart';
import 'table_field_schema_policy_tags.dart';
import 'table_field_schema_range_element_type.dart';

class const TableFieldSchema({
  /// [Optional] The categories attached to this field, used for field-level access control.
  final pulumi.Input<TableFieldSchemaCategories?>? categories,

  /// Optional. Collation specification of the field. It only can be set on string type field.
  final pulumi.Input<String?>? collation,

  /// Optional. A SQL expression to specify the default value for this field. It can only be set for top level fields (columns). You can use struct or array expression to specify default value for the entire struct or array. The valid SQL expressions are: - Literals for all data types, including STRUCT and ARRAY. - Following functions: - CURRENT_TIMESTAMP - CURRENT_TIME - CURRENT_DATE - CURRENT_DATETIME - GENERATE_UUID - RAND - SESSION_USER - ST_GEOGPOINT - Struct or array composed with the above allowed functions, for example, [CURRENT_DATE(), DATE '2020-01-01']
  final pulumi.Input<String?>? defaultValueExpression,

  /// [Optional] The field description. The maximum length is 1,024 characters.
  final pulumi.Input<String?>? description,

  /// [Optional] Describes the nested schema fields if the type property is set to RECORD.
  final pulumi.Input<List<TableFieldSchema>?>? fields,

  /// [Optional] Maximum length of values of this field for STRINGS or BYTES. If max_length is not specified, no maximum length constraint is imposed on this field. If type = "STRING", then max_length represents the maximum UTF-8 length of strings in this field. If type = "BYTES", then max_length represents the maximum number of bytes in this field. It is invalid to set this field if type ≠ "STRING" and ≠ "BYTES".
  final pulumi.Input<String?>? maxLength,

  /// [Optional] The field mode. Possible values include NULLABLE, REQUIRED and REPEATED. The default value is NULLABLE.
  final pulumi.Input<String?>? mode,

  /// [Required] The field name. The name must contain only letters (a-z, A-Z), numbers (0-9), or underscores (_), and must start with a letter or underscore. The maximum length is 300 characters.
  final pulumi.Input<String?>? name,
  final pulumi.Input<TableFieldSchemaPolicyTags?>? policyTags,

  /// [Optional] Precision (maximum number of total digits in base 10) and scale (maximum number of digits in the fractional part in base 10) constraints for values of this field for NUMERIC or BIGNUMERIC. It is invalid to set precision or scale if type ≠ "NUMERIC" and ≠ "BIGNUMERIC". If precision and scale are not specified, no value range constraint is imposed on this field insofar as values are permitted by the type. Values of this NUMERIC or BIGNUMERIC field must be in this range when: - Precision (P) and scale (S) are specified: [-10P-S + 10-S, 10P-S - 10-S] - Precision (P) is specified but not scale (and thus scale is interpreted to be equal to zero): [-10P + 1, 10P - 1]. Acceptable values for precision and scale if both are specified: - If type = "NUMERIC": 1 ≤ precision - scale ≤ 29 and 0 ≤ scale ≤ 9. - If type = "BIGNUMERIC": 1 ≤ precision - scale ≤ 38 and 0 ≤ scale ≤ 38. Acceptable values for precision if only precision is specified but not scale (and thus scale is interpreted to be equal to zero): - If type = "NUMERIC": 1 ≤ precision ≤ 29. - If type = "BIGNUMERIC": 1 ≤ precision ≤ 38. If scale is specified but not precision, then it is invalid.
  final pulumi.Input<String?>? precision,

  /// Optional. The subtype of the RANGE, if the type of this field is RANGE. If the type is RANGE, this field is required. Possible values for the field element type of a RANGE include: - DATE - DATETIME - TIMESTAMP
  final pulumi.Input<TableFieldSchemaRangeElementType?>? rangeElementType,

  /// Optional. Rounding Mode specification of the field. It only can be set on NUMERIC or BIGNUMERIC type fields.
  final pulumi.Input<String?>? roundingMode,

  /// [Optional] See documentation for precision.
  final pulumi.Input<String?>? scale,

  /// [Required] The field data type. Possible values include STRING, BYTES, INTEGER, INT64 (same as INTEGER), FLOAT, FLOAT64 (same as FLOAT), NUMERIC, BIGNUMERIC, BOOLEAN, BOOL (same as BOOLEAN), TIMESTAMP, DATE, TIME, DATETIME, INTERVAL, RECORD (where RECORD indicates that the field contains a nested schema) or STRUCT (same as RECORD).
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            TableFieldSchemaCategories,
            Map<String, dynamic>
          >(categories, (value) => value.toMap()),
      'collation': ?collation,
      'defaultValueExpression': ?defaultValueExpression,
      'description': ?description,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableFieldSchema>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<TableFieldSchema, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'maxLength': ?maxLength,
      'mode': ?mode,
      'name': ?name,
      'policyTags':
          ?pulumi.Input.mapOptionalInputValue<
            TableFieldSchemaPolicyTags,
            Map<String, dynamic>
          >(policyTags, (value) => value.toMap()),
      'precision': ?precision,
      'rangeElementType':
          ?pulumi.Input.mapOptionalInputValue<
            TableFieldSchemaRangeElementType,
            Map<String, dynamic>
          >(rangeElementType, (value) => value.toMap()),
      'roundingMode': ?roundingMode,
      'scale': ?scale,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalObjectInput(
        map['categories'],
        TableFieldSchemaCategories.fromMap,
      ),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      defaultValueExpression: pulumi.decodeOptionalInput(
        map['defaultValueExpression'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, TableFieldSchema.fromMap),
      ),
      maxLength: pulumi.decodeOptionalInput(
        map['maxLength'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyTags: pulumi.decodeOptionalObjectInput(
        map['policyTags'],
        TableFieldSchemaPolicyTags.fromMap,
      ),
      precision: pulumi.decodeOptionalInput(
        map['precision'],
        pulumi.decodeString,
      ),
      rangeElementType: pulumi.decodeOptionalObjectInput(
        map['rangeElementType'],
        TableFieldSchemaRangeElementType.fromMap,
      ),
      roundingMode: pulumi.decodeOptionalInput(
        map['roundingMode'],
        pulumi.decodeString,
      ),
      scale: pulumi.decodeOptionalInput(map['scale'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
