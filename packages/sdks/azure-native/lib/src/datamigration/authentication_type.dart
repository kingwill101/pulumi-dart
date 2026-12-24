import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication type to use for connection
enum AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueWindowsAuthentication("WindowsAuthentication"),
  valueSqlAuthentication("SqlAuthentication"),
  valueActiveDirectoryIntegrated("ActiveDirectoryIntegrated"),
  valueActiveDirectoryPassword("ActiveDirectoryPassword");

  static AuthenticationType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "WindowsAuthentication" => .valueWindowsAuthentication,
    "SqlAuthentication" => .valueSqlAuthentication,
    "ActiveDirectoryIntegrated" => .valueActiveDirectoryIntegrated,
    "ActiveDirectoryPassword" => .valueActiveDirectoryPassword,
    _ => throw ArgumentError('Unknown AuthenticationType value: $value'),
  };
}
