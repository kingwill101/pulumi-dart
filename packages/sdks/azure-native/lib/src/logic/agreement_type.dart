import 'package:pulumi/pulumi.dart' as pulumi;

/// The agreement type.
enum AgreementType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueAS2("AS2"),
  valueX12("X12"),
  valueEdifact("Edifact");

  static AgreementType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "AS2" => .valueAS2,
    "X12" => .valueX12,
    "Edifact" => .valueEdifact,
    _ => throw ArgumentError('Unknown AgreementType value: $value'),
  };
}
