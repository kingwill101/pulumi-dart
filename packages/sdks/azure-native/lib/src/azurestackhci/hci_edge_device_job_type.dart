import 'package:pulumi/pulumi.dart' as pulumi;

/// Job Type to support polymorphic resource.
enum HciEdgeDeviceJobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  collectLog("CollectLog"),
  remoteSupport("RemoteSupport");

  static HciEdgeDeviceJobType fromValue(String value) => switch (value) {
    "CollectLog" => .collectLog,
    "RemoteSupport" => .remoteSupport,
    _ => throw ArgumentError('Unknown HciEdgeDeviceJobType value: $value'),
  };
}
