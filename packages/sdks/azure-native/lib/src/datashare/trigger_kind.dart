import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of synchronization on trigger.
enum TriggerKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueScheduleBased("ScheduleBased");

  static TriggerKind fromValue(String value) => switch (value) {
    "ScheduleBased" => .valueScheduleBased,
    _ => throw ArgumentError('Unknown TriggerKind value: $value'),
  };
}
