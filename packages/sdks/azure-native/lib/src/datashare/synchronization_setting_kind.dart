import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of synchronization setting.
enum SynchronizationSettingKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueScheduleBased("ScheduleBased");

  static SynchronizationSettingKind fromValue(String value) => switch (value) {
    "ScheduleBased" => .valueScheduleBased,
    _ => throw ArgumentError(
      'Unknown SynchronizationSettingKind value: $value',
    ),
  };
}
