import 'package:pulumi/pulumi.dart' as pulumi;

/// Property to indicate if the Express Route Gateway has resiliency model of MultiHomed or SingleHomed
enum ResiliencyModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSingleHomed("SingleHomed"),
  valueMultiHomed("MultiHomed");

  static ResiliencyModel fromValue(String value) => switch (value) {
    "SingleHomed" => .valueSingleHomed,
    "MultiHomed" => .valueMultiHomed,
    _ => throw ArgumentError('Unknown ResiliencyModel value: $value'),
  };
}
