import 'package:pulumi/pulumi.dart' as pulumi;

/// Public Certificate Location
enum PublicCertificateLocation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCurrentUserMy("CurrentUserMy"),
  valueLocalMachineMy("LocalMachineMy"),
  valueUnknown("Unknown");

  static PublicCertificateLocation fromValue(String value) => switch (value) {
    "CurrentUserMy" => .valueCurrentUserMy,
    "LocalMachineMy" => .valueLocalMachineMy,
    "Unknown" => .valueUnknown,
    _ => throw ArgumentError('Unknown PublicCertificateLocation value: $value'),
  };
}
