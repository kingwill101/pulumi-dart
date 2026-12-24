import 'package:pulumi/pulumi.dart' as pulumi;

/// Only userAssignedIdentity is supported in this API version; other types may be supported in the future
enum CmkIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssignedIdentity("systemAssignedIdentity"),
  valueUserAssignedIdentity("userAssignedIdentity");

  static CmkIdentityType fromValue(String value) => switch (value) {
    "systemAssignedIdentity" => .valueSystemAssignedIdentity,
    "userAssignedIdentity" => .valueUserAssignedIdentity,
    _ => throw ArgumentError('Unknown CmkIdentityType value: $value'),
  };
}
