// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'memcache_parameters_response_memcache_v1beta2.dart';

class const NodeResponseMemcacheV1beta2({
  /// Hostname or IP address of the Memcached node used by the clients to connect to the Memcached server on this node.
  required final pulumi.Input<String> host,

  /// The full version of memcached server running on this node. e.g. - memcached-1.5.16
  required final pulumi.Input<String> memcacheFullVersion,

  /// Major version of memcached server running on this node, e.g. MEMCACHE_1_5
  required final pulumi.Input<String> memcacheVersion,

  /// Identifier of the Memcached node. The node id does not include project or location like the Memcached instance name.
  required final pulumi.Input<String> nodeId,

  /// User defined parameters currently applied to the node.
  required final pulumi.Input<MemcacheParametersResponseMemcacheV1beta2>
  parameters,

  /// The port number of the Memcached server on this node.
  required final pulumi.Input<int> port,

  /// Current state of the Memcached node.
  required final pulumi.Input<String> state,

  /// Returns true if there is an update waiting to be applied
  required final pulumi.Input<bool> updateAvailable,

  /// Location (GCP Zone) for the Memcached node.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'memcacheFullVersion': memcacheFullVersion,
      'memcacheVersion': memcacheVersion,
      'nodeId': nodeId,
      'parameters':
          pulumi.Input.mapInputValue<
            MemcacheParametersResponseMemcacheV1beta2,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'port': port,
      'state': state,
      'updateAvailable': updateAvailable,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      memcacheFullVersion: pulumi.decodeInput(
        map['memcacheFullVersion'],
        pulumi.decodeString,
      ),
      memcacheVersion: pulumi.decodeInput(
        map['memcacheVersion'],
        pulumi.decodeString,
      ),
      nodeId: pulumi.decodeInput(map['nodeId'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        MemcacheParametersResponseMemcacheV1beta2.fromMap,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateAvailable: pulumi.decodeInput(
        map['updateAvailable'],
        pulumi.decodeBool,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
