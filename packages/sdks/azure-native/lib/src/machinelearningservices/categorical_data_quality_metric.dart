import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The categorical data quality metric to calculate.
enum CategoricalDataQualityMetric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nullValueRate("NullValueRate"),
  dataTypeErrorRate("DataTypeErrorRate"),
  outOfBoundsRate("OutOfBoundsRate");

  static CategoricalDataQualityMetric fromValue(String value) =>
      switch (value) {
        "NullValueRate" => .nullValueRate,
        "DataTypeErrorRate" => .dataTypeErrorRate,
        "OutOfBoundsRate" => .outOfBoundsRate,
        _ => throw ArgumentError(
          'Unknown CategoricalDataQualityMetric value: $value',
        ),
      };
}
