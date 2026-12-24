import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The industry vertical that the data store registers.
enum DataStoreIndustryVertical(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  industryVerticalUnspecified("INDUSTRY_VERTICAL_UNSPECIFIED"),
  generic("GENERIC"),
  media("MEDIA");

  static DataStoreIndustryVertical fromValue(String value) => switch (value) {
    "INDUSTRY_VERTICAL_UNSPECIFIED" => .industryVerticalUnspecified,
    "GENERIC" => .generic,
    "MEDIA" => .media,
    _ => throw ArgumentError('Unknown DataStoreIndustryVertical value: $value'),
  };
}
