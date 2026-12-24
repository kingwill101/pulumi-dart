import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum of the Target reference type.
enum TargetReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueChaosTarget("ChaosTarget");

  static TargetReferenceType fromValue(String value) => switch (value) {
    "ChaosTarget" => .valueChaosTarget,
    _ => throw ArgumentError('Unknown TargetReferenceType value: $value'),
  };
}
