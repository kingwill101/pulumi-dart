import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind (type) of Enterprise Policy.
enum EnterprisePolicyKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lockbox("Lockbox"),
  privateEndpoint("PrivateEndpoint"),
  encryption("Encryption"),
  networkInjection("NetworkInjection"),
  identity("Identity");

  static EnterprisePolicyKind fromValue(String value) => switch (value) {
    "Lockbox" => .lockbox,
    "PrivateEndpoint" => .privateEndpoint,
    "Encryption" => .encryption,
    "NetworkInjection" => .networkInjection,
    "Identity" => .identity,
    _ => throw ArgumentError('Unknown EnterprisePolicyKind value: $value'),
  };
}
