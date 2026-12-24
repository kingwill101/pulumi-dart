import 'package:pulumi/pulumi.dart' as pulumi;

/// whether to send notification under any event.
enum SendAllEvents(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("true"),
  false_("false");

  static SendAllEvents fromValue(String value) => switch (value) {
    "true" => .true_,
    "false" => .false_,
    _ => throw ArgumentError('Unknown SendAllEvents value: $value'),
  };
}
