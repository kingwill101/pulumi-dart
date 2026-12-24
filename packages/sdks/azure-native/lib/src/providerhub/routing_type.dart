import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource routing type.
enum RoutingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  proxyOnly("ProxyOnly"),
  hostBased("HostBased"),
  extension("Extension"),
  tenant("Tenant"),
  fanout("Fanout"),
  locationBased("LocationBased"),
  failover("Failover"),
  cascadeExtension("CascadeExtension"),
  childFanout("ChildFanout"),
  cascadeAuthorizedExtension("CascadeAuthorizedExtension"),
  bypassEndpointSelectionOptimization("BypassEndpointSelectionOptimization"),
  locationMapping("LocationMapping"),
  serviceFanout("ServiceFanout");

  static RoutingType fromValue(String value) => switch (value) {
    "Default" => .default_,
    "ProxyOnly" => .proxyOnly,
    "HostBased" => .hostBased,
    "Extension" => .extension,
    "Tenant" => .tenant,
    "Fanout" => .fanout,
    "LocationBased" => .locationBased,
    "Failover" => .failover,
    "CascadeExtension" => .cascadeExtension,
    "ChildFanout" => .childFanout,
    "CascadeAuthorizedExtension" => .cascadeAuthorizedExtension,
    "BypassEndpointSelectionOptimization" =>
      .bypassEndpointSelectionOptimization,
    "LocationMapping" => .locationMapping,
    "ServiceFanout" => .serviceFanout,
    _ => throw ArgumentError('Unknown RoutingType value: $value'),
  };
}
