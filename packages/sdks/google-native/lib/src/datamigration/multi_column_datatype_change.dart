// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_numeric_filter.dart';
import 'source_text_filter.dart';

/// Options to configure rule type MultiColumnDatatypeChange. The rule is used to change the data type and associated properties of multiple columns at once. The rule filter field can refer to one or more entities. The rule scope can be one of:Column. This rule requires additional filters to be specified beyond the basic rule filter field, which is the source data type, but the rule supports additional filtering capabilities such as the minimum and maximum field length. All additional filters which are specified are required to be met in order for the rule to be applied (logical AND between the fields).
class const MultiColumnDatatypeChange({
  /// Optional. Custom engine specific features.
  final pulumi.Input<Map<String, String>?>? customFeatures,

  /// New data type.
  required final pulumi.Input<String> newDataType,

  /// Optional. Column fractional seconds precision - used only for timestamp based datatypes - if not specified and relevant uses the source column fractional seconds precision.
  final pulumi.Input<int?>? overrideFractionalSecondsPrecision,

  /// Optional. Column length - e.g. varchar (50) - if not specified and relevant uses the source column length.
  final pulumi.Input<String?>? overrideLength,

  /// Optional. Column precision - when relevant - if not specified and relevant uses the source column precision.
  final pulumi.Input<int?>? overridePrecision,

  /// Optional. Column scale - when relevant - if not specified and relevant uses the source column scale.
  final pulumi.Input<int?>? overrideScale,

  /// Filter on source data type.
  required final pulumi.Input<String> sourceDataTypeFilter,

  /// Optional. Filter for fixed point number data types such as NUMERIC/NUMBER.
  final pulumi.Input<SourceNumericFilter?>? sourceNumericFilter,

  /// Optional. Filter for text-based data types like varchar.
  final pulumi.Input<SourceTextFilter?>? sourceTextFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFeatures': ?customFeatures,
      'newDataType': newDataType,
      'overrideFractionalSecondsPrecision': ?overrideFractionalSecondsPrecision,
      'overrideLength': ?overrideLength,
      'overridePrecision': ?overridePrecision,
      'overrideScale': ?overrideScale,
      'sourceDataTypeFilter': sourceDataTypeFilter,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFeatures: pulumi.decodeOptionalInput(
        map['customFeatures'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      newDataType: pulumi.decodeInput(map['newDataType'], pulumi.decodeString),
      overrideFractionalSecondsPrecision: pulumi.decodeOptionalInput(
        map['overrideFractionalSecondsPrecision'],
        pulumi.decodeInt,
      ),
      overrideLength: pulumi.decodeOptionalInput(
        map['overrideLength'],
        pulumi.decodeString,
      ),
      overridePrecision: pulumi.decodeOptionalInput(
        map['overridePrecision'],
        pulumi.decodeInt,
      ),
      overrideScale: pulumi.decodeOptionalInput(
        map['overrideScale'],
        pulumi.decodeInt,
      ),
      sourceDataTypeFilter: pulumi.decodeInput(
        map['sourceDataTypeFilter'],
        pulumi.decodeString,
      ),
      sourceNumericFilter: pulumi.decodeOptionalObjectInput(
        map['sourceNumericFilter'],
        SourceNumericFilter.fromMap,
      ),
      sourceTextFilter: pulumi.decodeOptionalObjectInput(
        map['sourceTextFilter'],
        SourceTextFilter.fromMap,
      ),
    );
  }
}
