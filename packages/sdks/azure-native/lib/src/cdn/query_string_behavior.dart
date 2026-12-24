import 'package:pulumi/pulumi.dart' as pulumi;

/// Caching behavior for the requests
enum QueryStringBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  include("Include"),
  includeAll("IncludeAll"),
  exclude("Exclude"),
  excludeAll("ExcludeAll");

  static QueryStringBehavior fromValue(String value) => switch (value) {
    "Include" => .include,
    "IncludeAll" => .includeAll,
    "Exclude" => .exclude,
    "ExcludeAll" => .excludeAll,
    _ => throw ArgumentError('Unknown QueryStringBehavior value: $value'),
  };
}
