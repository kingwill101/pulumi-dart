import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the .NET Component.
enum DotNetComponentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAspireDashboard("AspireDashboard");

  static DotNetComponentType fromValue(String value) => switch (value) {
    "AspireDashboard" => .valueAspireDashboard,
    _ => throw ArgumentError('Unknown DotNetComponentType value: $value'),
  };
}
