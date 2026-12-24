import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of package source for a archive.
enum PackageSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRemote("remote");

  static PackageSourceType fromValue(String value) => switch (value) {
    "remote" => .valueRemote,
    _ => throw ArgumentError('Unknown PackageSourceType value: $value'),
  };
}
