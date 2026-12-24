// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_control_plane_endpoints_config_dns_endpoint_config.dart';
import 'get_cluster_control_plane_endpoints_config_ip_endpoints_config.dart';

class const GetClusterControlPlaneEndpointsConfig({
  /// DNS endpoint configuration.
  required final pulumi.Input<
    List<GetClusterControlPlaneEndpointsConfigDnsEndpointConfig>
  >
  dnsEndpointConfigs,

  /// IP endpoint configuration.
  required final pulumi.Input<
    List<GetClusterControlPlaneEndpointsConfigIpEndpointsConfig>
  >
  ipEndpointsConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsEndpointConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterControlPlaneEndpointsConfigDnsEndpointConfig>,
            List<Map<String, dynamic>>
          >(
            dnsEndpointConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterControlPlaneEndpointsConfigDnsEndpointConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipEndpointsConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterControlPlaneEndpointsConfigIpEndpointsConfig>,
            List<Map<String, dynamic>>
          >(
            ipEndpointsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterControlPlaneEndpointsConfigIpEndpointsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsEndpointConfigs: pulumi.decodeInput(
        map['dnsEndpointConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterControlPlaneEndpointsConfigDnsEndpointConfig.fromMap,
        ),
      ),
      ipEndpointsConfigs: pulumi.decodeInput(
        map['ipEndpointsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterControlPlaneEndpointsConfigIpEndpointsConfig.fromMap,
        ),
      ),
    );
  }
}
