// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'psc_config_response_redis_v1beta1.dart';

/// Endpoints on each network, for Redis clients to connect to the cluster.
class const DiscoveryEndpointResponseRedisV1beta1({
  /// Address of the exposed Redis endpoint used by clients to connect to the service. The address could be either IP or hostname.
  required final pulumi.Input<String> address,

  /// The port number of the exposed Redis endpoint.
  required final pulumi.Input<int> port,

  /// Customer configuration for where the endpoint is created and accessed from.
  required final pulumi.Input<PscConfigResponseRedisV1beta1> pscConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'port': port,
      'pscConfig':
          pulumi.Input.mapInputValue<
            PscConfigResponseRedisV1beta1,
            Map<String, dynamic>
          >(pscConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      pscConfig: pulumi.decodeObjectInput(
        map['pscConfig'],
        PscConfigResponseRedisV1beta1.fromMap,
      ),
    );
  }
}
