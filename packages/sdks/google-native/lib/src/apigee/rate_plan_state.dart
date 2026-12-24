import 'package:pulumi/pulumi.dart' as pulumi;

/// Current state of the rate plan (draft or published).
enum RatePlanState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  draft("DRAFT"),
  published("PUBLISHED");

  static RatePlanState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "DRAFT" => .draft,
    "PUBLISHED" => .published,
    _ => throw ArgumentError('Unknown RatePlanState value: $value'),
  };
}
