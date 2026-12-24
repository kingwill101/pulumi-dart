// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_numeric_filter.dart';
import 'source_text_filter.dart';
import 'value_transformation.dart';

/// Options to configure rule type ConditionalColumnSetValue. The rule is used to transform the data which is being replicated/migrated. The rule filter field can refer to one or more entities. The rule scope can be one of: Column.
class const ConditionalColumnSetValue({
  /// Optional. Custom engine specific features.
  final pulumi.Input<Map<String, String>?>? customFeatures,

  /// Optional. Optional filter on source column precision and scale. Used for fixed point numbers such as NUMERIC/NUMBER data types.
  final pulumi.Input<SourceNumericFilter?>? sourceNumericFilter,

  /// Optional. Optional filter on source column length. Used for text based data types like varchar.
  final pulumi.Input<SourceTextFilter?>? sourceTextFilter,

  /// Description of data transformation during migration.
  required final pulumi.Input<ValueTransformation> valueTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFeatures': ?customFeatures,
      'sourceNumericFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SourceNumericFilter,
            Map<String, dynamic>
          >(sourceNumericFilter, (value) => value.toMap()),
      'sourceTextFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SourceTextFilter,
            Map<String, dynamic>
          >(sourceTextFilter, (value) => value.toMap()),
      'valueTransformation':
          pulumi.Input.mapInputValue<ValueTransformation, Map<String, dynamic>>(
            valueTransformation,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFeatures: pulumi.decodeOptionalInput(
        map['customFeatures'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sourceNumericFilter: pulumi.decodeOptionalObjectInput(
        map['sourceNumericFilter'],
        SourceNumericFilter.fromMap,
      ),
      sourceTextFilter: pulumi.decodeOptionalObjectInput(
        map['sourceTextFilter'],
        SourceTextFilter.fromMap,
      ),
      valueTransformation: pulumi.decodeObjectInput(
        map['valueTransformation'],
        ValueTransformation.fromMap,
      ),
    );
  }
}
