import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction of traffic to mirror, either INGRESS, EGRESS, or BOTH. The default is BOTH.
enum PacketMirroringFilterDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  both("BOTH"),
  egress("EGRESS"),
  ingress("INGRESS");

  static PacketMirroringFilterDirection fromValue(String value) =>
      switch (value) {
        "BOTH" => .both,
        "EGRESS" => .egress,
        "INGRESS" => .ingress,
        _ => throw ArgumentError(
          'Unknown PacketMirroringFilterDirection value: $value',
        ),
      };
}
