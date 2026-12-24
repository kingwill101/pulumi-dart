import 'package:pulumi/pulumi.dart' as pulumi;

enum RequestTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePreReleaseAccess("PreReleaseAccess");

  static RequestTypes fromValue(String value) => switch (value) {
    "PreReleaseAccess" => .valuePreReleaseAccess,
    _ => throw ArgumentError('Unknown RequestTypes value: $value'),
  };
}
