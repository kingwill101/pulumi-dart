import 'package:pulumi/pulumi.dart' as pulumi;

/// linux_isolation allows overriding the docker runtime used for containers started on Linux.
enum GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyLinuxIsolation(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  linuxIsolationUnspecified("LINUX_ISOLATION_UNSPECIFIED"),
  gvisor("GVISOR"),
  off("OFF");

  static GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyLinuxIsolation
  fromValue(String value) => switch (value) {
    "LINUX_ISOLATION_UNSPECIFIED" => .linuxIsolationUnspecified,
    "GVISOR" => .gvisor,
    "OFF" => .off,
    _ => throw ArgumentError(
      'Unknown GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyLinuxIsolation value: $value',
    ),
  };
}
