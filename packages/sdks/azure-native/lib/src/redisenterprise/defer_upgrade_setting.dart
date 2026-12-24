import 'package:pulumi/pulumi.dart' as pulumi;

/// Option to defer upgrade when newest version is released - default is NotDeferred. Learn more: https://aka.ms/redisversionupgrade
enum DeferUpgradeSetting(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDeferred("Deferred"),
  valueNotDeferred("NotDeferred");

  static DeferUpgradeSetting fromValue(String value) => switch (value) {
    "Deferred" => .valueDeferred,
    "NotDeferred" => .valueNotDeferred,
    _ => throw ArgumentError('Unknown DeferUpgradeSetting value: $value'),
  };
}
