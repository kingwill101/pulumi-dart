import 'package:pulumi/pulumi.dart' as pulumi;

/// Address prefix type.
enum AddressPrefixType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPPrefix("IPPrefix"),
  valueServiceTag("ServiceTag");

  static AddressPrefixType fromValue(String value) => switch (value) {
    "IPPrefix" => .valueIPPrefix,
    "ServiceTag" => .valueServiceTag,
    _ => throw ArgumentError('Unknown AddressPrefixType value: $value'),
  };
}
