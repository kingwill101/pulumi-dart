// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_discovery_endpoint_psc_config.dart';

class const ClusterDiscoveryEndpoint({
  /// Output only. The IP allocated on the consumer network for the PSC forwarding rule.
  final pulumi.Input<String?>? address,

  /// Output only. The port number of the exposed Redis endpoint.
  final pulumi.Input<int?>? port,

  /// Output only. Customer configuration for where the endpoint
  /// is created and accessed from.
  /// Structure is documented below.
  final pulumi.Input<ClusterDiscoveryEndpointPscConfig?>? pscConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'port': ?port,
      'pscConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterDiscoveryEndpointPscConfig,
            Map<String, dynamic>
          >(pscConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      pscConfig: pulumi.decodeOptionalObjectInput(
        map['pscConfig'],
        ClusterDiscoveryEndpointPscConfig.fromMap,
      ),
    );
  }
}
