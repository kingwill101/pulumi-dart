// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_numeric_filter_numeric_filter_option.dart';

/// Filter for fixed point number data types such as NUMERIC/NUMBER
class const SourceNumericFilter({
  /// Enum to set the option defining the datatypes numeric filter has to be applied to
  required final pulumi.Input<SourceNumericFilterNumericFilterOption>
  numericFilterOption,

  /// Optional. The filter will match columns with precision smaller than or equal to this number.
  final pulumi.Input<int?>? sourceMaxPrecisionFilter,

  /// Optional. The filter will match columns with scale smaller than or equal to this number.
  final pulumi.Input<int?>? sourceMaxScaleFilter,

  /// Optional. The filter will match columns with precision greater than or equal to this number.
  final pulumi.Input<int?>? sourceMinPrecisionFilter,

  /// Optional. The filter will match columns with scale greater than or equal to this number.
  final pulumi.Input<int?>? sourceMinScaleFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numericFilterOption':
          pulumi.Input.mapInputValue<
            SourceNumericFilterNumericFilterOption,
            String
          >(numericFilterOption, (value) => value.wireValue),
      'sourceMaxPrecisionFilter': ?sourceMaxPrecisionFilter,
      'sourceMaxScaleFilter': ?sourceMaxScaleFilter,
      'sourceMinPrecisionFilter': ?sourceMinPrecisionFilter,
      'sourceMinScaleFilter': ?sourceMinScaleFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numericFilterOption: pulumi.decodeEnumInput(
        map['numericFilterOption'],
        SourceNumericFilterNumericFilterOption.fromValue,
      ),
      sourceMaxPrecisionFilter: pulumi.decodeOptionalInput(
        map['sourceMaxPrecisionFilter'],
        pulumi.decodeInt,
      ),
      sourceMaxScaleFilter: pulumi.decodeOptionalInput(
        map['sourceMaxScaleFilter'],
        pulumi.decodeInt,
      ),
      sourceMinPrecisionFilter: pulumi.decodeOptionalInput(
        map['sourceMinPrecisionFilter'],
        pulumi.decodeInt,
      ),
      sourceMinScaleFilter: pulumi.decodeOptionalInput(
        map['sourceMinScaleFilter'],
        pulumi.decodeInt,
      ),
    );
  }
}
