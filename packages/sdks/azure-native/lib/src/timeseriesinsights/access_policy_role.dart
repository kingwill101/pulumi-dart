import 'package:pulumi/pulumi.dart' as pulumi;

/// A role defining the data plane operations that a principal can perform on a Time Series Insights client.
enum AccessPolicyRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReader("Reader"),
  valueContributor("Contributor");

  static AccessPolicyRole fromValue(String value) => switch (value) {
    "Reader" => .valueReader,
    "Contributor" => .valueContributor,
    _ => throw ArgumentError('Unknown AccessPolicyRole value: $value'),
  };
}
