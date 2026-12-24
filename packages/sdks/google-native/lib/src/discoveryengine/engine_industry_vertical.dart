import 'package:pulumi/pulumi.dart' as pulumi;

/// The industry vertical that the engine registers. The restriction of the Engine industry vertical is based on DataStore: If unspecified, default to `GENERIC`. Vertical on Engine has to match vertical of the DataStore liniked to the engine.
enum EngineIndustryVertical(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  industryVerticalUnspecified("INDUSTRY_VERTICAL_UNSPECIFIED"),
  generic("GENERIC"),
  media("MEDIA");

  static EngineIndustryVertical fromValue(String value) => switch (value) {
    "INDUSTRY_VERTICAL_UNSPECIFIED" => .industryVerticalUnspecified,
    "GENERIC" => .generic,
    "MEDIA" => .media,
    _ => throw ArgumentError('Unknown EngineIndustryVertical value: $value'),
  };
}
