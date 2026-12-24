import 'package:pulumi/pulumi.dart' as pulumi;

/// The Pfs Group used in IKE Phase 2 for new child SA.
enum PfsGroup(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valuePFS1("PFS1"),
  valuePFS2("PFS2"),
  valuePFS2048("PFS2048"),
  valueECP256("ECP256"),
  valueECP384("ECP384"),
  valuePFS24("PFS24"),
  valuePFS14("PFS14"),
  valuePFSMM("PFSMM");

  static PfsGroup fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "PFS1" => .valuePFS1,
    "PFS2" => .valuePFS2,
    "PFS2048" => .valuePFS2048,
    "ECP256" => .valueECP256,
    "ECP384" => .valueECP384,
    "PFS24" => .valuePFS24,
    "PFS14" => .valuePFS14,
    "PFSMM" => .valuePFSMM,
    _ => throw ArgumentError('Unknown PfsGroup value: $value'),
  };
}
