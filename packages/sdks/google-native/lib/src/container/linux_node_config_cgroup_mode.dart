import 'package:pulumi/pulumi.dart' as pulumi;

/// cgroup_mode specifies the cgroup mode to be used on the node.
enum LinuxNodeConfigCgroupMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cgroupModeUnspecified("CGROUP_MODE_UNSPECIFIED"),
  cgroupModeV1("CGROUP_MODE_V1"),
  cgroupModeV2("CGROUP_MODE_V2");

  static LinuxNodeConfigCgroupMode fromValue(String value) => switch (value) {
    "CGROUP_MODE_UNSPECIFIED" => .cgroupModeUnspecified,
    "CGROUP_MODE_V1" => .cgroupModeV1,
    "CGROUP_MODE_V2" => .cgroupModeV2,
    _ => throw ArgumentError('Unknown LinuxNodeConfigCgroupMode value: $value'),
  };
}
