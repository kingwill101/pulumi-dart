import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mechanism for authenticated denial-of-existence responses. Can only be changed while the state is OFF.
enum ManagedZoneDnsSecConfigNonExistence(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nsec("nsec"),
  nsec3("nsec3");

  static ManagedZoneDnsSecConfigNonExistence fromValue(String value) =>
      switch (value) {
        "nsec" => .nsec,
        "nsec3" => .nsec3,
        _ => throw ArgumentError(
          'Unknown ManagedZoneDnsSecConfigNonExistence value: $value',
        ),
      };
}
