import 'package:pulumi/pulumi.dart' as pulumi;

/// Expedited rollout intent.
enum ExpeditedRolloutIntent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  hotfix("Hotfix");

  static ExpeditedRolloutIntent fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Hotfix" => .hotfix,
    _ => throw ArgumentError('Unknown ExpeditedRolloutIntent value: $value'),
  };
}
