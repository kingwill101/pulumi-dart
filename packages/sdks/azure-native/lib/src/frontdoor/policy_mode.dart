import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes if it is in detection mode or prevention mode at policy level.
enum PolicyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  prevention("Prevention"),
  detection("Detection");

  static PolicyMode fromValue(String value) => switch (value) {
    "Prevention" => .prevention,
    "Detection" => .detection,
    _ => throw ArgumentError('Unknown PolicyMode value: $value'),
  };
}
