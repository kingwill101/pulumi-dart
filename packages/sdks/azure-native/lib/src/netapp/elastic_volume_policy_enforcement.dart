import 'package:pulumi/pulumi.dart' as pulumi;

/// The property to decide policy is enforced or not on the volume
enum ElasticVolumePolicyEnforcement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enforced("Enforced"),
  notEnforced("NotEnforced");

  static ElasticVolumePolicyEnforcement fromValue(String value) =>
      switch (value) {
        "Enforced" => .enforced,
        "NotEnforced" => .notEnforced,
        _ => throw ArgumentError(
          'Unknown ElasticVolumePolicyEnforcement value: $value',
        ),
      };
}
