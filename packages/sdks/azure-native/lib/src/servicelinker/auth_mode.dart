import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Indicates how to configure authentication. If optInAllAuth, service linker configures authentication such as enabling identity on source resource and granting RBAC roles. If optOutAllAuth, opt out authentication setup. Default is optInAllAuth.
enum AuthMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOptInAllAuth("optInAllAuth"),
  valueOptOutAllAuth("optOutAllAuth");

  static AuthMode fromValue(String value) => switch (value) {
    "optInAllAuth" => .valueOptInAllAuth,
    "optOutAllAuth" => .valueOptOutAllAuth,
    _ => throw ArgumentError('Unknown AuthMode value: $value'),
  };
}
