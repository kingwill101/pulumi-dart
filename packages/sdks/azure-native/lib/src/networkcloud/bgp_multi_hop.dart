import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator to enable multi-hop peering support.
enum BgpMultiHop(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static BgpMultiHop fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown BgpMultiHop value: $value'),
  };
}
