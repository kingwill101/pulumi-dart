// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_discovery_endpoint_psc_config.dart';

class const GetClusterDiscoveryEndpoint({
  /// Output only. Network address of the exposed Redis endpoint used by clients to connect to the service.
  required final pulumi.Input<String> address,

  /// Output only. The port number of the exposed Redis endpoint.
  required final pulumi.Input<int> port,

  /// Output only. Customer configuration for where the endpoint
  /// is created and accessed from.
  required final pulumi.Input<List<GetClusterDiscoveryEndpointPscConfig>>
  pscConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'port': port,
      'pscConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterDiscoveryEndpointPscConfig>,
            List<Map<String, dynamic>>
          >(
            pscConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterDiscoveryEndpointPscConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      pscConfigs: pulumi.decodeInput(
        map['pscConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterDiscoveryEndpointPscConfig.fromMap,
        ),
      ),
    );
  }
}
