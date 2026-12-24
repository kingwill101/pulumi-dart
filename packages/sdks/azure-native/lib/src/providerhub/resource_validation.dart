import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource validation.
enum ResourceValidation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  reservedWords("ReservedWords"),
  profaneWords("ProfaneWords");

  static ResourceValidation fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "ReservedWords" => .reservedWords,
    "ProfaneWords" => .profaneWords,
    _ => throw ArgumentError('Unknown ResourceValidation value: $value'),
  };
}
