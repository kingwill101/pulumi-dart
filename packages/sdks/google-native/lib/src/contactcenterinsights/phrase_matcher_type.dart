import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of this phrase matcher.
enum PhraseMatcherType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  phraseMatcherTypeUnspecified("PHRASE_MATCHER_TYPE_UNSPECIFIED"),
  allOf("ALL_OF"),
  anyOf("ANY_OF");

  static PhraseMatcherType fromValue(String value) => switch (value) {
    "PHRASE_MATCHER_TYPE_UNSPECIFIED" => .phraseMatcherTypeUnspecified,
    "ALL_OF" => .allOf,
    "ANY_OF" => .anyOf,
    _ => throw ArgumentError('Unknown PhraseMatcherType value: $value'),
  };
}
