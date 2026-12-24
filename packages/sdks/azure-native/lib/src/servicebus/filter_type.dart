import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter type that is evaluated against a BrokeredMessage.
enum FilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSqlFilter("SqlFilter"),
  valueCorrelationFilter("CorrelationFilter");

  static FilterType fromValue(String value) => switch (value) {
    "SqlFilter" => .valueSqlFilter,
    "CorrelationFilter" => .valueCorrelationFilter,
    _ => throw ArgumentError('Unknown FilterType value: $value'),
  };
}
