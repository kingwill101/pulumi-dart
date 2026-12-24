import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the user configurable setting to display the linux azure hybrid use
/// benefit.
enum AzureHybridUseBenefit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  yes("Yes"),
  no("No");

  static AzureHybridUseBenefit fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Yes" => .yes,
    "No" => .no,
    _ => throw ArgumentError('Unknown AzureHybridUseBenefit value: $value'),
  };
}
