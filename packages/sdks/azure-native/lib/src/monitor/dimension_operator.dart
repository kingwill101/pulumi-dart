import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator for dimension values
enum DimensionOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInclude("Include"),
  valueExclude("Exclude");

  static DimensionOperator fromValue(String value) => switch (value) {
    "Include" => .valueInclude,
    "Exclude" => .valueExclude,
    _ => throw ArgumentError('Unknown DimensionOperator value: $value'),
  };
}
