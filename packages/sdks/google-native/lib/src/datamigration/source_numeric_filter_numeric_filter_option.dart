import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Enum to set the option defining the datatypes numeric filter has to be applied to
enum SourceNumericFilterNumericFilterOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  numericFilterOptionUnspecified("NUMERIC_FILTER_OPTION_UNSPECIFIED"),
  numericFilterOptionAll("NUMERIC_FILTER_OPTION_ALL"),
  numericFilterOptionLimit("NUMERIC_FILTER_OPTION_LIMIT"),
  numericFilterOptionLimitless("NUMERIC_FILTER_OPTION_LIMITLESS");

  static SourceNumericFilterNumericFilterOption fromValue(String value) =>
      switch (value) {
        "NUMERIC_FILTER_OPTION_UNSPECIFIED" => .numericFilterOptionUnspecified,
        "NUMERIC_FILTER_OPTION_ALL" => .numericFilterOptionAll,
        "NUMERIC_FILTER_OPTION_LIMIT" => .numericFilterOptionLimit,
        "NUMERIC_FILTER_OPTION_LIMITLESS" => .numericFilterOptionLimitless,
        _ => throw ArgumentError(
          'Unknown SourceNumericFilterNumericFilterOption value: $value',
        ),
      };
}
