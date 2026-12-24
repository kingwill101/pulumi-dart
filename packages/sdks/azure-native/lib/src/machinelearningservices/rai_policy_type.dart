import 'package:pulumi/pulumi.dart' as pulumi;

/// Content Filters policy type.
enum RaiPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUserManaged("UserManaged"),
  valueSystemManaged("SystemManaged");

  static RaiPolicyType fromValue(String value) => switch (value) {
    "UserManaged" => .valueUserManaged,
    "SystemManaged" => .valueSystemManaged,
    _ => throw ArgumentError('Unknown RaiPolicyType value: $value'),
  };
}
