import 'package:pulumi/pulumi.dart' as pulumi;

enum RouterNatEndpointTypesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  endpointTypeManagedProxyLb("ENDPOINT_TYPE_MANAGED_PROXY_LB"),
  endpointTypeSwg("ENDPOINT_TYPE_SWG"),
  endpointTypeVm("ENDPOINT_TYPE_VM");

  static RouterNatEndpointTypesItem fromValue(String value) => switch (value) {
    "ENDPOINT_TYPE_MANAGED_PROXY_LB" => .endpointTypeManagedProxyLb,
    "ENDPOINT_TYPE_SWG" => .endpointTypeSwg,
    "ENDPOINT_TYPE_VM" => .endpointTypeVm,
    _ => throw ArgumentError(
      'Unknown RouterNatEndpointTypesItem value: $value',
    ),
  };
}
