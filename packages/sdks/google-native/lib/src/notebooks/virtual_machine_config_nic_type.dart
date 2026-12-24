import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of vNIC to be used on this interface. This may be gVNIC or VirtioNet.
enum VirtualMachineConfigNicType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecifiedNicType("UNSPECIFIED_NIC_TYPE"),
  virtioNet("VIRTIO_NET"),
  gvnic("GVNIC");

  static VirtualMachineConfigNicType fromValue(String value) => switch (value) {
    "UNSPECIFIED_NIC_TYPE" => .unspecifiedNicType,
    "VIRTIO_NET" => .virtioNet,
    "GVNIC" => .gvnic,
    _ => throw ArgumentError(
      'Unknown VirtualMachineConfigNicType value: $value',
    ),
  };
}
