import 'package:pulumi/pulumi.dart' as pulumi;

/// The language the notification should be sent on.
enum Language(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enUs("en-us");

  static Language fromValue(String value) => switch (value) {
    "en-us" => .enUs,
    _ => throw ArgumentError('Unknown Language value: $value'),
  };
}
