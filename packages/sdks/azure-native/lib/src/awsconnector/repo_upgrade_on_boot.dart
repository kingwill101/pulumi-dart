import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum RepoUpgradeOnBoot(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nONE("NONE"),
  sECURITY("SECURITY");

  static RepoUpgradeOnBoot fromValue(String value) => switch (value) {
    "NONE" => .nONE,
    "SECURITY" => .sECURITY,
    _ => throw ArgumentError('Unknown RepoUpgradeOnBoot value: $value'),
  };
}
