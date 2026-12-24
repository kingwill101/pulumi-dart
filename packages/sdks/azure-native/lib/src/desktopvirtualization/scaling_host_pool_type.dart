import 'package:pulumi/pulumi.dart' as pulumi;

/// HostPool type for desktop.
enum ScalingHostPoolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePooled("Pooled");

  static ScalingHostPoolType fromValue(String value) => switch (value) {
    "Pooled" => .valuePooled,
    _ => throw ArgumentError('Unknown ScalingHostPoolType value: $value'),
  };
}
