import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of a Diagnostic Log category for a resource type this setting is applied to. To obtain the list of Diagnostic Log categories for a resource, first perform a GET diagnostic settings operation.
enum Category(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAuditLogs("AuditLogs"),
  valueSignInLogs("SignInLogs");

  static Category fromValue(String value) => switch (value) {
    "AuditLogs" => .valueAuditLogs,
    "SignInLogs" => .valueSignInLogs,
    _ => throw ArgumentError('Unknown Category value: $value'),
  };
}
