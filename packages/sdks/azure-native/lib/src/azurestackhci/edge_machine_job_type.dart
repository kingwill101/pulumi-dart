import 'package:pulumi/pulumi.dart' as pulumi;

/// Job Type to support polymorphic resource.
enum EdgeMachineJobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  collectLog("CollectLog"),
  remoteSupport("RemoteSupport"),
  provisionOs("ProvisionOs"),
  downloadOs("DownloadOs");

  static EdgeMachineJobType fromValue(String value) => switch (value) {
    "CollectLog" => .collectLog,
    "RemoteSupport" => .remoteSupport,
    "ProvisionOs" => .provisionOs,
    "DownloadOs" => .downloadOs,
    _ => throw ArgumentError('Unknown EdgeMachineJobType value: $value'),
  };
}
