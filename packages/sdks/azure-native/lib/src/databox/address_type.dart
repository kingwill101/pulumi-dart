import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of address.
enum AddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueResidential("Residential"),
  valueCommercial("Commercial");

  static AddressType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Residential" => .valueResidential,
    "Commercial" => .valueCommercial,
    _ => throw ArgumentError('Unknown AddressType value: $value'),
  };
}
