import 'package:pulumi/pulumi.dart' as pulumi;

/// This property allows you to specify if the requests will be allowed to access the host endpoints. Possible values are: 'Allow', 'Deny'.
enum EndpointAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  deny("Deny");

  static EndpointAccess fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Deny" => .deny,
    _ => throw ArgumentError('Unknown EndpointAccess value: $value'),
  };
}
