// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_numeric_filter_response.dart';
import 'source_text_filter_response.dart';
import 'value_transformation_response.dart';

/// Options to configure rule type ConditionalColumnSetValue. The rule is used to transform the data which is being replicated/migrated. The rule filter field can refer to one or more entities. The rule scope can be one of: Column.
class const ConditionalColumnSetValueResponse({
  /// Optional. Custom engine specific features.
  required final pulumi.Input<Map<String, String>> customFeatures,

  /// Optional. Optional filter on source column precision and scale. Used for fixed point numbers such as NUMERIC/NUMBER data types.
  required final pulumi.Input<SourceNumericFilterResponse> sourceNumericFilter,

  /// Optional. Optional filter on source column length. Used for text based data types like varchar.
  required final pulumi.Input<SourceTextFilterResponse> sourceTextFilter,

  /// Description of data transformation during migration.
  required final pulumi.Input<ValueTransformationResponse> valueTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFeatures': customFeatures,
      'sourceNumericFilter':
          pulumi.Input.mapInputValue<
            SourceNumericFilterResponse,
            Map<String, dynamic>
          >(sourceNumericFilter, (value) => value.toMap()),
      'sourceTextFilter':
          pulumi.Input.mapInputValue<
            SourceTextFilterResponse,
            Map<String, dynamic>
          >(sourceTextFilter, (value) => value.toMap()),
      'valueTransformation':
          pulumi.Input.mapInputValue<
            ValueTransformationResponse,
            Map<String, dynamic>
          >(valueTransformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFeatures: pulumi.decodeInput(
        map['customFeatures'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sourceNumericFilter: pulumi.decodeObjectInput(
        map['sourceNumericFilter'],
        SourceNumericFilterResponse.fromMap,
      ),
      sourceTextFilter: pulumi.decodeObjectInput(
        map['sourceTextFilter'],
        SourceTextFilterResponse.fromMap,
      ),
      valueTransformation: pulumi.decodeObjectInput(
        map['valueTransformation'],
        ValueTransformationResponse.fromMap,
      ),
    );
  }
}
