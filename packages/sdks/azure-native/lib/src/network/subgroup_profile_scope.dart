import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope of the subgroup profile.
enum SubgroupProfileScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  verticalConnect("VerticalConnect");

  static SubgroupProfileScope fromValue(String value) => switch (value) {
    "None" => .none,
    "VerticalConnect" => .verticalConnect,
    _ => throw ArgumentError('Unknown SubgroupProfileScope value: $value'),
  };
}
