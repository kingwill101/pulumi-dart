import 'package:pulumi/pulumi.dart' as pulumi;

/// The hypothesis status of the hunt.
enum HypothesisStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueInvalidated("Invalidated"),
  valueValidated("Validated");

  static HypothesisStatus fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Invalidated" => .valueInvalidated,
    "Validated" => .valueValidated,
    _ => throw ArgumentError('Unknown HypothesisStatus value: $value'),
  };
}
