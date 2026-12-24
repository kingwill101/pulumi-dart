import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The numerical data quality metric to calculate.
enum NumericalDataQualityMetric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nullValueRate("NullValueRate"),
  dataTypeErrorRate("DataTypeErrorRate"),
  outOfBoundsRate("OutOfBoundsRate");

  static NumericalDataQualityMetric fromValue(String value) => switch (value) {
    "NullValueRate" => .nullValueRate,
    "DataTypeErrorRate" => .dataTypeErrorRate,
    "OutOfBoundsRate" => .outOfBoundsRate,
    _ => throw ArgumentError(
      'Unknown NumericalDataQualityMetric value: $value',
    ),
  };
}
