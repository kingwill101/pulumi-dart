import 'package:pulumi/pulumi.dart' as pulumi;

/// Operating system feed type of the device group.
enum OSFeedType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  retail("Retail"),
  retailEval("RetailEval");

  static OSFeedType fromValue(String value) => switch (value) {
    "Retail" => .retail,
    "RetailEval" => .retailEval,
    _ => throw ArgumentError('Unknown OSFeedType value: $value'),
  };
}
