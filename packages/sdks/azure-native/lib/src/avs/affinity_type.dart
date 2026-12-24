import 'package:pulumi/pulumi.dart' as pulumi;

/// placement policy affinity type
enum AffinityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  affinity("Affinity"),
  antiAffinity("AntiAffinity");

  static AffinityType fromValue(String value) => switch (value) {
    "Affinity" => .affinity,
    "AntiAffinity" => .antiAffinity,
    _ => throw ArgumentError('Unknown AffinityType value: $value'),
  };
}
