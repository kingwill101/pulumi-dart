import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the indexing mode.
enum IndexingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueConsistent("consistent"),
  valueLazy("lazy"),
  valueNone("none");

  static IndexingMode fromValue(String value) => switch (value) {
    "consistent" => .valueConsistent,
    "lazy" => .valueLazy,
    "none" => .valueNone,
    _ => throw ArgumentError('Unknown IndexingMode value: $value'),
  };
}
