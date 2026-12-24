import 'package:pulumi/pulumi.dart' as pulumi;

/// The filter type you want to apply on organizational units and accounts.
enum DeploymentTargetsAccountFilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dIFFERENCE("DIFFERENCE"),
  iNTERSECTION("INTERSECTION"),
  nONE("NONE"),
  uNION("UNION");

  static DeploymentTargetsAccountFilterType fromValue(String value) =>
      switch (value) {
        "DIFFERENCE" => .dIFFERENCE,
        "INTERSECTION" => .iNTERSECTION,
        "NONE" => .nONE,
        "UNION" => .uNION,
        _ => throw ArgumentError(
          'Unknown DeploymentTargetsAccountFilterType value: $value',
        ),
      };
}
