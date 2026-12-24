import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy override setting for the community. Specifies whether to apply enclave-specific policies or disable policy enforcement.
enum PolicyOverride(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnclave("Enclave"),
  valueNone("None");

  static PolicyOverride fromValue(String value) => switch (value) {
    "Enclave" => .valueEnclave,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown PolicyOverride value: $value'),
  };
}
