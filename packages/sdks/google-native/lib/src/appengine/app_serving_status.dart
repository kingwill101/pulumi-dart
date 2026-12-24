import 'package:pulumi/pulumi.dart' as pulumi;

/// Serving status of this application.
enum AppServingStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  serving("SERVING"),
  userDisabled("USER_DISABLED"),
  systemDisabled("SYSTEM_DISABLED");

  static AppServingStatus fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "SERVING" => .serving,
    "USER_DISABLED" => .userDisabled,
    "SYSTEM_DISABLED" => .systemDisabled,
    _ => throw ArgumentError('Unknown AppServingStatus value: $value'),
  };
}
