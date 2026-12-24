import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of vNIC to be used on this interface. This may be gVNIC or VirtioNet.
enum NetworkInterfaceNicTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gvnic("GVNIC"),
  unspecifiedNicType("UNSPECIFIED_NIC_TYPE"),
  virtioNet("VIRTIO_NET");

  static NetworkInterfaceNicTypeComputeV1 fromValue(String value) =>
      switch (value) {
        "GVNIC" => .gvnic,
        "UNSPECIFIED_NIC_TYPE" => .unspecifiedNicType,
        "VIRTIO_NET" => .virtioNet,
        _ => throw ArgumentError(
          'Unknown NetworkInterfaceNicTypeComputeV1 value: $value',
        ),
      };
}
