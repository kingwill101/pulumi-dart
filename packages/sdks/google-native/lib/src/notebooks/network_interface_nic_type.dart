import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of vNIC to be used on this interface. This may be gVNIC or VirtioNet.
enum NetworkInterfaceNicType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nicTypeUnspecified("NIC_TYPE_UNSPECIFIED"),
  virtioNet("VIRTIO_NET"),
  gvnic("GVNIC");

  static NetworkInterfaceNicType fromValue(String value) => switch (value) {
    "NIC_TYPE_UNSPECIFIED" => .nicTypeUnspecified,
    "VIRTIO_NET" => .virtioNet,
    "GVNIC" => .gvnic,
    _ => throw ArgumentError('Unknown NetworkInterfaceNicType value: $value'),
  };
}
