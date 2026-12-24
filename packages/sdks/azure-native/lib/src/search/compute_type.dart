import 'package:pulumi/pulumi.dart' as pulumi;

/// Configure this property to support the search service using either the Default Compute or Azure Confidential Compute.
enum ComputeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  confidential("Confidential");

  static ComputeType fromValue(String value) => switch (value) {
    "Default" => .default_,
    "Confidential" => .confidential,
    _ => throw ArgumentError('Unknown ComputeType value: $value'),
  };
}
