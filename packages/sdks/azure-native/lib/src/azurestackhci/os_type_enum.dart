import 'package:pulumi/pulumi.dart' as pulumi;

/// OsType - string specifying whether the OS is Linux or Windows
enum OsTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLinux("Linux"),
  valueWindows("Windows");

  static OsTypeEnum fromValue(String value) => switch (value) {
    "Linux" => .valueLinux,
    "Windows" => .valueWindows,
    _ => throw ArgumentError('Unknown OsTypeEnum value: $value'),
  };
}
