import 'package:pulumi/pulumi.dart' as pulumi;

/// The trailing separator policy.
enum TrailingSeparatorPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNotAllowed("NotAllowed"),
  valueOptional("Optional"),
  valueMandatory("Mandatory");

  static TrailingSeparatorPolicy fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "NotAllowed" => .valueNotAllowed,
    "Optional" => .valueOptional,
    "Mandatory" => .valueMandatory,
    _ => throw ArgumentError('Unknown TrailingSeparatorPolicy value: $value'),
  };
}
