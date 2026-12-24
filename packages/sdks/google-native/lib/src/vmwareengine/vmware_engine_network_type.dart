import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. VMware Engine network type.
enum VmwareEngineNetworkType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  legacy("LEGACY"),
  standard("STANDARD");

  static VmwareEngineNetworkType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "LEGACY" => .legacy,
    "STANDARD" => .standard,
    _ => throw ArgumentError('Unknown VmwareEngineNetworkType value: $value'),
  };
}
