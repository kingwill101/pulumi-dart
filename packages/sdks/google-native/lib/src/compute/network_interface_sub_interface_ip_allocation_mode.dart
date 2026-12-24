import 'package:pulumi/pulumi.dart' as pulumi;

enum NetworkInterfaceSubInterfaceIpAllocationMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  allocateIp("ALLOCATE_IP"),
  doNotAllocateIp("DO_NOT_ALLOCATE_IP"),
  unspecified("UNSPECIFIED");

  static NetworkInterfaceSubInterfaceIpAllocationMode fromValue(String value) =>
      switch (value) {
        "ALLOCATE_IP" => .allocateIp,
        "DO_NOT_ALLOCATE_IP" => .doNotAllocateIp,
        "UNSPECIFIED" => .unspecified,
        _ => throw ArgumentError(
          'Unknown NetworkInterfaceSubInterfaceIpAllocationMode value: $value',
        ),
      };
}
