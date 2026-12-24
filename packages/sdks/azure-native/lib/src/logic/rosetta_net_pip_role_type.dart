import 'package:pulumi/pulumi.dart' as pulumi;

/// The RosettaNet ProcessConfiguration role type.
enum RosettaNetPipRoleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueFunctional("Functional"),
  valueOrganizational("Organizational"),
  valueEmployee("Employee");

  static RosettaNetPipRoleType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Functional" => .valueFunctional,
    "Organizational" => .valueOrganizational,
    "Employee" => .valueEmployee,
    _ => throw ArgumentError('Unknown RosettaNetPipRoleType value: $value'),
  };
}
