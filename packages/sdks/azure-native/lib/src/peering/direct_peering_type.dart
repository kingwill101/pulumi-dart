import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of direct peering.
enum DirectPeeringType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEdge("Edge"),
  valueTransit("Transit"),
  valueCdn("Cdn"),
  valueInternal("Internal"),
  valueIx("Ix"),
  valueIxRs("IxRs"),
  valueVoice("Voice"),
  valueEdgeZoneForOperators("EdgeZoneForOperators");

  static DirectPeeringType fromValue(String value) => switch (value) {
    "Edge" => .valueEdge,
    "Transit" => .valueTransit,
    "Cdn" => .valueCdn,
    "Internal" => .valueInternal,
    "Ix" => .valueIx,
    "IxRs" => .valueIxRs,
    "Voice" => .valueVoice,
    "EdgeZoneForOperators" => .valueEdgeZoneForOperators,
    _ => throw ArgumentError('Unknown DirectPeeringType value: $value'),
  };
}
