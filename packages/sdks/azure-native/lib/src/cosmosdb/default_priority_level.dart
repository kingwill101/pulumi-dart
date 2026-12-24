import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to indicate default Priority Level of request for Priority Based Execution.
enum DefaultPriorityLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHigh("High"),
  valueLow("Low");

  static DefaultPriorityLevel fromValue(String value) => switch (value) {
    "High" => .valueHigh,
    "Low" => .valueLow,
    _ => throw ArgumentError('Unknown DefaultPriorityLevel value: $value'),
  };
}
