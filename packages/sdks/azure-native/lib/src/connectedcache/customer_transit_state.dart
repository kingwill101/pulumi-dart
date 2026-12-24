import 'package:pulumi/pulumi.dart' as pulumi;

/// Customer resource transit state.
enum CustomerTransitState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noTransit("NoTransit"),
  combinedTransit("CombinedTransit"),
  transitOnly("TransitOnly");

  static CustomerTransitState fromValue(String value) => switch (value) {
    "NoTransit" => .noTransit,
    "CombinedTransit" => .combinedTransit,
    "TransitOnly" => .transitOnly,
    _ => throw ArgumentError('Unknown CustomerTransitState value: $value'),
  };
}
