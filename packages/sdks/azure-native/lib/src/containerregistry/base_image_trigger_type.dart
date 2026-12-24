import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the auto trigger for base image dependency updates.
enum BaseImageTriggerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAll("All"),
  valueRuntime("Runtime");

  static BaseImageTriggerType fromValue(String value) => switch (value) {
    "All" => .valueAll,
    "Runtime" => .valueRuntime,
    _ => throw ArgumentError('Unknown BaseImageTriggerType value: $value'),
  };
}
