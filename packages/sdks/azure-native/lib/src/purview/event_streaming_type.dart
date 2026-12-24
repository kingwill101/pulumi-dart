import 'package:pulumi/pulumi.dart' as pulumi;

/// The event streaming service type
enum EventStreamingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  managed("Managed"),
  azure("Azure");

  static EventStreamingType fromValue(String value) => switch (value) {
    "None" => .none,
    "Managed" => .managed,
    "Azure" => .azure,
    _ => throw ArgumentError('Unknown EventStreamingType value: $value'),
  };
}
