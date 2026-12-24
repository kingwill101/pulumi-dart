import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of VNet solution.
enum VNetSolutionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueServiceEndpoint("serviceEndpoint"),
  valuePrivateLink("privateLink");

  static VNetSolutionType fromValue(String value) => switch (value) {
    "serviceEndpoint" => .valueServiceEndpoint,
    "privateLink" => .valuePrivateLink,
    _ => throw ArgumentError('Unknown VNetSolutionType value: $value'),
  };
}
