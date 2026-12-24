// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter for fixed point number data types such as NUMERIC/NUMBER
class const SourceNumericFilterResponse({
  /// Enum to set the option defining the datatypes numeric filter has to be applied to
  required final pulumi.Input<String> numericFilterOption,

  /// Optional. The filter will match columns with precision smaller than or equal to this number.
  required final pulumi.Input<int> sourceMaxPrecisionFilter,

  /// Optional. The filter will match columns with scale smaller than or equal to this number.
  required final pulumi.Input<int> sourceMaxScaleFilter,

  /// Optional. The filter will match columns with precision greater than or equal to this number.
  required final pulumi.Input<int> sourceMinPrecisionFilter,

  /// Optional. The filter will match columns with scale greater than or equal to this number.
  required final pulumi.Input<int> sourceMinScaleFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numericFilterOption': numericFilterOption,
      'sourceMaxPrecisionFilter': sourceMaxPrecisionFilter,
      'sourceMaxScaleFilter': sourceMaxScaleFilter,
      'sourceMinPrecisionFilter': sourceMinPrecisionFilter,
      'sourceMinScaleFilter': sourceMinScaleFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numericFilterOption: pulumi.decodeInput(
        map['numericFilterOption'],
        pulumi.decodeString,
      ),
      sourceMaxPrecisionFilter: pulumi.decodeInput(
        map['sourceMaxPrecisionFilter'],
        pulumi.decodeInt,
      ),
      sourceMaxScaleFilter: pulumi.decodeInput(
        map['sourceMaxScaleFilter'],
        pulumi.decodeInt,
      ),
      sourceMinPrecisionFilter: pulumi.decodeInput(
        map['sourceMinPrecisionFilter'],
        pulumi.decodeInt,
      ),
      sourceMinScaleFilter: pulumi.decodeInput(
        map['sourceMinScaleFilter'],
        pulumi.decodeInt,
      ),
    );
  }
}
