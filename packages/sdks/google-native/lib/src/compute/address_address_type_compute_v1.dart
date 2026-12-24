import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of address to reserve, either INTERNAL or EXTERNAL. If unspecified, defaults to EXTERNAL.
enum AddressAddressTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  external("EXTERNAL"),
  internal("INTERNAL"),
  unspecifiedType("UNSPECIFIED_TYPE");

  static AddressAddressTypeComputeV1 fromValue(String value) => switch (value) {
    "EXTERNAL" => .external,
    "INTERNAL" => .internal,
    "UNSPECIFIED_TYPE" => .unspecifiedType,
    _ => throw ArgumentError(
      'Unknown AddressAddressTypeComputeV1 value: $value',
    ),
  };
}
