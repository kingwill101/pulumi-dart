import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum AttachmentStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  attached("attached"),
  attaching("attaching"),
  detached("detached"),
  detaching("detaching");

  static AttachmentStatus fromValue(String value) => switch (value) {
    "attached" => .attached,
    "attaching" => .attaching,
    "detached" => .detached,
    "detaching" => .detaching,
    _ => throw ArgumentError('Unknown AttachmentStatus value: $value'),
  };
}
