import 'package:pulumi/pulumi.dart' as pulumi;

/// Valid actions for a filtering tag. Exclusion takes priority over inclusion.
enum TagAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInclude("Include"),
  valueExclude("Exclude");

  static TagAction fromValue(String value) => switch (value) {
    "Include" => .valueInclude,
    "Exclude" => .valueExclude,
    _ => throw ArgumentError('Unknown TagAction value: $value'),
  };
}
