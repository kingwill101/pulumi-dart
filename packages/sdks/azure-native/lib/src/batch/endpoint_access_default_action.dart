import 'package:pulumi/pulumi.dart' as pulumi;

/// Default action for endpoint access. It is only applicable when publicNetworkAccess is enabled.
enum EndpointAccessDefaultAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  deny("Deny");

  static EndpointAccessDefaultAction fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Deny" => .deny,
    _ => throw ArgumentError(
      'Unknown EndpointAccessDefaultAction value: $value',
    ),
  };
}
