// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_control_plane_endpoints_config_dns_endpoint_config.dart';
import 'cluster_control_plane_endpoints_config_ip_endpoints_config.dart';

class const ClusterControlPlaneEndpointsConfig({
  /// DNS endpoint configuration.
  final pulumi.Input<ClusterControlPlaneEndpointsConfigDnsEndpointConfig?>?
  dnsEndpointConfig,

  /// IP endpoint configuration.
  final pulumi.Input<ClusterControlPlaneEndpointsConfigIpEndpointsConfig?>?
  ipEndpointsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsEndpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlaneEndpointsConfigDnsEndpointConfig,
            Map<String, dynamic>
          >(dnsEndpointConfig, (value) => value.toMap()),
      'ipEndpointsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlaneEndpointsConfigIpEndpointsConfig,
            Map<String, dynamic>
          >(ipEndpointsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsEndpointConfig: pulumi.decodeOptionalObjectInput(
        map['dnsEndpointConfig'],
        ClusterControlPlaneEndpointsConfigDnsEndpointConfig.fromMap,
      ),
      ipEndpointsConfig: pulumi.decodeOptionalObjectInput(
        map['ipEndpointsConfig'],
        ClusterControlPlaneEndpointsConfigIpEndpointsConfig.fromMap,
      ),
    );
  }
}
