import 'package:pulumi/pulumi.dart' as pulumi;

/// the dimension operator. Only 'Equals' and 'NotEquals' are supported. 'Equals' being equal to any of the values. 'NotEquals' being not equal to all of the values
enum ScaleRuleMetricDimensionOperationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueNotEquals("NotEquals");

  static ScaleRuleMetricDimensionOperationType fromValue(String value) =>
      switch (value) {
        "Equals" => .valueEquals,
        "NotEquals" => .valueNotEquals,
        _ => throw ArgumentError(
          'Unknown ScaleRuleMetricDimensionOperationType value: $value',
        ),
      };
}
