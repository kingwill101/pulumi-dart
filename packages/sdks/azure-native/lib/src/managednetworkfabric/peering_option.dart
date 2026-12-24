import 'package:pulumi/pulumi.dart' as pulumi;

/// Peering option list.
enum PeeringOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOptionA("OptionA"),
  valueOptionB("OptionB");

  static PeeringOption fromValue(String value) => switch (value) {
    "OptionA" => .valueOptionA,
    "OptionB" => .valueOptionB,
    _ => throw ArgumentError('Unknown PeeringOption value: $value'),
  };
}
