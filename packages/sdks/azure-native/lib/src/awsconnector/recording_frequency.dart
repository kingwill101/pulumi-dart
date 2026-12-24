import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum RecordingFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cONTINUOUS("CONTINUOUS"),
  dAILY("DAILY");

  static RecordingFrequency fromValue(String value) => switch (value) {
    "CONTINUOUS" => .cONTINUOUS,
    "DAILY" => .dAILY,
    _ => throw ArgumentError('Unknown RecordingFrequency value: $value'),
  };
}
