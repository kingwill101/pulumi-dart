import 'package:pulumi/pulumi.dart' as pulumi;

/// The signed request scope.
enum SignedRequestScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resourceUri("ResourceUri"),
  endpoint("Endpoint");

  static SignedRequestScope fromValue(String value) => switch (value) {
    "ResourceUri" => .resourceUri,
    "Endpoint" => .endpoint,
    _ => throw ArgumentError('Unknown SignedRequestScope value: $value'),
  };
}
