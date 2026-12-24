import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction of port mirroring profile.
enum PortMirroringDirectionEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iNGRESS("INGRESS"),
  eGRESS("EGRESS"),
  bIDIRECTIONAL("BIDIRECTIONAL");

  static PortMirroringDirectionEnum fromValue(String value) => switch (value) {
    "INGRESS" => .iNGRESS,
    "EGRESS" => .eGRESS,
    "BIDIRECTIONAL" => .bIDIRECTIONAL,
    _ => throw ArgumentError(
      'Unknown PortMirroringDirectionEnum value: $value',
    ),
  };
}
