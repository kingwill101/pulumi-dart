import 'package:pulumi/pulumi.dart' as pulumi;

/// Publisher type of the namespace topic.
enum PublisherType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCustom("Custom");

  static PublisherType fromValue(String value) => switch (value) {
    "Custom" => .valueCustom,
    _ => throw ArgumentError('Unknown PublisherType value: $value'),
  };
}
