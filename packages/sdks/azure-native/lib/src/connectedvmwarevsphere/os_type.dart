import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the type of the os.
enum OsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindows("Windows"),
  valueLinux("Linux"),
  valueOther("Other");

  static OsType fromValue(String value) => switch (value) {
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    "Other" => .valueOther,
    _ => throw ArgumentError('Unknown OsType value: $value'),
  };
}
