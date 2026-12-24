import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the category of the SLI, used to classify signals such as Availability and Latency.
enum Category(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  availability("Availability"),
  latency("Latency");

  static Category fromValue(String value) => switch (value) {
    "Availability" => .availability,
    "Latency" => .latency,
    _ => throw ArgumentError('Unknown Category value: $value'),
  };
}
