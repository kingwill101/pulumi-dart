import 'package:pulumi/pulumi.dart' as pulumi;

/// Values can be systemAssignedIdentity or userAssignedIdentity
enum IdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssignedIdentity("systemAssignedIdentity"),
  valueUserAssignedIdentity("userAssignedIdentity"),
  valueDelegatedResourceIdentity("delegatedResourceIdentity");

  static IdentityType fromValue(String value) => switch (value) {
    "systemAssignedIdentity" => .valueSystemAssignedIdentity,
    "userAssignedIdentity" => .valueUserAssignedIdentity,
    "delegatedResourceIdentity" => .valueDelegatedResourceIdentity,
    _ => throw ArgumentError('Unknown IdentityType value: $value'),
  };
}
