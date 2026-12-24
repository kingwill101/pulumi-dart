import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual Machine priority
enum VmPriority(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dedicated("Dedicated"),
  lowPriority("LowPriority");

  static VmPriority fromValue(String value) => switch (value) {
    "Dedicated" => .dedicated,
    "LowPriority" => .lowPriority,
    _ => throw ArgumentError('Unknown VmPriority value: $value'),
  };
}
