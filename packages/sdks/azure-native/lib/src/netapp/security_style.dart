import 'package:pulumi/pulumi.dart' as pulumi;

/// The security style of volume, default unix, defaults to ntfs for dual protocol or CIFS protocol
enum SecurityStyle(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNtfs("ntfs"),
  valueUnix("unix");

  static SecurityStyle fromValue(String value) => switch (value) {
    "ntfs" => .valueNtfs,
    "unix" => .valueUnix,
    _ => throw ArgumentError('Unknown SecurityStyle value: $value'),
  };
}
