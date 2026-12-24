import 'package:pulumi/pulumi.dart' as pulumi;

/// The publisher scope.
enum PublisherScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valuePrivate("Private");

  static PublisherScope fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Private" => .valuePrivate,
    _ => throw ArgumentError('Unknown PublisherScope value: $value'),
  };
}
