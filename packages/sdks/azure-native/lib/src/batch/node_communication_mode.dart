import 'package:pulumi/pulumi.dart' as pulumi;

/// If omitted, the default value is Default.
enum NodeCommunicationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  classic("Classic"),
  simplified("Simplified");

  static NodeCommunicationMode fromValue(String value) => switch (value) {
    "Default" => .default_,
    "Classic" => .classic,
    "Simplified" => .simplified,
    _ => throw ArgumentError('Unknown NodeCommunicationMode value: $value'),
  };
}
