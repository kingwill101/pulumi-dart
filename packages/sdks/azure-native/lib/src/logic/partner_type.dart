import 'package:pulumi/pulumi.dart' as pulumi;

/// The partner type.
enum PartnerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueB2B("B2B");

  static PartnerType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "B2B" => .valueB2B,
    _ => throw ArgumentError('Unknown PartnerType value: $value'),
  };
}
