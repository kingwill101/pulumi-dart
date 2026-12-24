import 'package:pulumi/pulumi.dart' as pulumi;

/// Not used by Apigee.
enum OrganizationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  typeTrial("TYPE_TRIAL"),
  typePaid("TYPE_PAID"),
  typeInternal("TYPE_INTERNAL");

  static OrganizationType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "TYPE_TRIAL" => .typeTrial,
    "TYPE_PAID" => .typePaid,
    "TYPE_INTERNAL" => .typeInternal,
    _ => throw ArgumentError('Unknown OrganizationType value: $value'),
  };
}
