import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of application being monitored.
enum ApplicationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  web("web"),
  other("other");

  static ApplicationType fromValue(String value) => switch (value) {
    "web" => .web,
    "other" => .other,
    _ => throw ArgumentError('Unknown ApplicationType value: $value'),
  };
}
