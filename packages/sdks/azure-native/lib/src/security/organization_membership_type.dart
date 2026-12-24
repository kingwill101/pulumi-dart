import 'package:pulumi/pulumi.dart' as pulumi;

/// The multi cloud account's membership type in the organization
enum OrganizationMembershipType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  member("Member"),
  organization("Organization");

  static OrganizationMembershipType fromValue(String value) => switch (value) {
    "Member" => .member,
    "Organization" => .organization,
    _ => throw ArgumentError(
      'Unknown OrganizationMembershipType value: $value',
    ),
  };
}
