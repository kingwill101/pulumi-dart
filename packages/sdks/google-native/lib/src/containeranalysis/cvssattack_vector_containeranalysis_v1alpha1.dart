import 'package:pulumi/pulumi.dart' as pulumi;

/// Base Metrics Represents the intrinsic characteristics of a vulnerability that are constant over time and across user environments. Defined in CVSS v3, CVSS v2
enum CVSSAttackVectorContaineranalysisV1alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  attackVectorUnspecified("ATTACK_VECTOR_UNSPECIFIED"),
  attackVectorNetwork("ATTACK_VECTOR_NETWORK"),
  attackVectorAdjacent("ATTACK_VECTOR_ADJACENT"),
  attackVectorLocal("ATTACK_VECTOR_LOCAL"),
  attackVectorPhysical("ATTACK_VECTOR_PHYSICAL");

  static CVSSAttackVectorContaineranalysisV1alpha1 fromValue(String value) =>
      switch (value) {
        "ATTACK_VECTOR_UNSPECIFIED" => .attackVectorUnspecified,
        "ATTACK_VECTOR_NETWORK" => .attackVectorNetwork,
        "ATTACK_VECTOR_ADJACENT" => .attackVectorAdjacent,
        "ATTACK_VECTOR_LOCAL" => .attackVectorLocal,
        "ATTACK_VECTOR_PHYSICAL" => .attackVectorPhysical,
        _ => throw ArgumentError(
          'Unknown CVSSAttackVectorContaineranalysisV1alpha1 value: $value',
        ),
      };
}
