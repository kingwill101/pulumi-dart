import 'package:pulumi/pulumi.dart' as pulumi;

/// The network function type.
enum NetworkFunctionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueVirtualNetworkFunction("VirtualNetworkFunction"),
  valueContainerizedNetworkFunction("ContainerizedNetworkFunction");

  static NetworkFunctionType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "VirtualNetworkFunction" => .valueVirtualNetworkFunction,
    "ContainerizedNetworkFunction" => .valueContainerizedNetworkFunction,
    _ => throw ArgumentError('Unknown NetworkFunctionType value: $value'),
  };
}
