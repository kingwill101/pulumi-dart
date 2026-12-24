import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of network endpoints in this network endpoint group. Can be one of GCE_VM_IP, GCE_VM_IP_PORT, NON_GCP_PRIVATE_IP_PORT, INTERNET_FQDN_PORT, INTERNET_IP_PORT, SERVERLESS, PRIVATE_SERVICE_CONNECT.
enum GlobalNetworkEndpointGroupNetworkEndpointTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  gceVmIp("GCE_VM_IP"),
  gceVmIpPort("GCE_VM_IP_PORT"),
  internetFqdnPort("INTERNET_FQDN_PORT"),
  internetIpPort("INTERNET_IP_PORT"),
  nonGcpPrivateIpPort("NON_GCP_PRIVATE_IP_PORT"),
  privateServiceConnect("PRIVATE_SERVICE_CONNECT"),
  serverless("SERVERLESS");

  static GlobalNetworkEndpointGroupNetworkEndpointTypeComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "GCE_VM_IP" => .gceVmIp,
    "GCE_VM_IP_PORT" => .gceVmIpPort,
    "INTERNET_FQDN_PORT" => .internetFqdnPort,
    "INTERNET_IP_PORT" => .internetIpPort,
    "NON_GCP_PRIVATE_IP_PORT" => .nonGcpPrivateIpPort,
    "PRIVATE_SERVICE_CONNECT" => .privateServiceConnect,
    "SERVERLESS" => .serverless,
    _ => throw ArgumentError(
      'Unknown GlobalNetworkEndpointGroupNetworkEndpointTypeComputeBeta value: $value',
    ),
  };
}
