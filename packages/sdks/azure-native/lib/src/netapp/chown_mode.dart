import 'package:pulumi/pulumi.dart' as pulumi;

/// This parameter specifies who is authorized to change the ownership of a file. restricted - Only root user can change the ownership of the file. unrestricted - Non-root users can change ownership of files that they own.
enum ChownMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRestricted("Restricted"),
  valueUnrestricted("Unrestricted");

  static ChownMode fromValue(String value) => switch (value) {
    "Restricted" => .valueRestricted,
    "Unrestricted" => .valueUnrestricted,
    _ => throw ArgumentError('Unknown ChownMode value: $value'),
  };
}
