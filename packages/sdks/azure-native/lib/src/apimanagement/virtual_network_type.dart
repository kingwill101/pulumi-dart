import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of VPN in which API Management service needs to be configured in. None (Default Value) means the API Management service is not part of any Virtual Network, External means the API Management deployment is set up inside a Virtual Network having an Internet Facing Endpoint, and Internal means that API Management deployment is setup inside a Virtual Network having an Intranet Facing Endpoint only.
enum VirtualNetworkType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueExternal("External"),
  valueInternal("Internal");

  static VirtualNetworkType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "External" => .valueExternal,
    "Internal" => .valueInternal,
    _ => throw ArgumentError('Unknown VirtualNetworkType value: $value'),
  };
}
