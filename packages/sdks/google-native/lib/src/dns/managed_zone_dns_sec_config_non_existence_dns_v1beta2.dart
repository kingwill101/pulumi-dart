import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mechanism for authenticated denial-of-existence responses. Can only be changed while the state is OFF.
enum ManagedZoneDnsSecConfigNonExistenceDnsV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  nsec("nsec"),
  nsec3("nsec3");

  static ManagedZoneDnsSecConfigNonExistenceDnsV1beta2 fromValue(
    String value,
  ) => switch (value) {
    "nsec" => .nsec,
    "nsec3" => .nsec3,
    _ => throw ArgumentError(
      'Unknown ManagedZoneDnsSecConfigNonExistenceDnsV1beta2 value: $value',
    ),
  };
}
