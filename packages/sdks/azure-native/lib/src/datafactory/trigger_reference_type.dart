import 'package:pulumi/pulumi.dart' as pulumi;

/// Trigger reference type.
enum TriggerReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  triggerReference("TriggerReference");

  static TriggerReferenceType fromValue(String value) => switch (value) {
    "TriggerReference" => .triggerReference,
    _ => throw ArgumentError('Unknown TriggerReferenceType value: $value'),
  };
}
