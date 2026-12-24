import 'package:pulumi/pulumi.dart' as pulumi;

/// Source type of the content
enum SourceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLocalWorkspace("LocalWorkspace"),
  valueCommunity("Community"),
  valueSolution("Solution"),
  valueSourceRepository("SourceRepository");

  static SourceKind fromValue(String value) => switch (value) {
    "LocalWorkspace" => .valueLocalWorkspace,
    "Community" => .valueCommunity,
    "Solution" => .valueSolution,
    "SourceRepository" => .valueSourceRepository,
    _ => throw ArgumentError('Unknown SourceKind value: $value'),
  };
}
