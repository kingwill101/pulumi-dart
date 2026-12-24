import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether or not this packet mirroring takes effect. If set to FALSE, this packet mirroring policy will not be enforced on the network. The default is TRUE.
enum PacketMirroringEnableComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  false_("FALSE"),
  true_("TRUE");

  static PacketMirroringEnableComputeV1 fromValue(String value) =>
      switch (value) {
        "FALSE" => .false_,
        "TRUE" => .true_,
        _ => throw ArgumentError(
          'Unknown PacketMirroringEnableComputeV1 value: $value',
        ),
      };
}
