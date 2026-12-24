// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceMemcacheNode({
  /// Hostname or IP address of the Memcached node used by the clients to connect to the Memcached server on this node.
  required final pulumi.Input<String> host,

  /// Identifier of the Memcached node. The node id does not include project or location like the Memcached instance name.
  required final pulumi.Input<String> nodeId,

  /// The port number of the Memcached server on this node.
  required final pulumi.Input<int> port,

  /// Current state of the Memcached node.
  required final pulumi.Input<String> state,

  /// Location (GCP Zone) for the Memcached node.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'nodeId': nodeId,
      'port': port,
      'state': state,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      nodeId: pulumi.decodeInput(map['nodeId'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
