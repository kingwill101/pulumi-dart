import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage media tier of the file share.
enum MediaTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sSD("SSD");

  static MediaTier fromValue(String value) => switch (value) {
    "SSD" => .sSD,
    _ => throw ArgumentError('Unknown MediaTier value: $value'),
  };
}
