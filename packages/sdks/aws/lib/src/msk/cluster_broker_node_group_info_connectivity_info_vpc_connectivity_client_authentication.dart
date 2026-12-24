// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_broker_node_group_info_connectivity_info_vpc_connectivity_client_authentication_sasl.dart';

class const ClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthentication({
  /// Configuration block for specifying SASL client authentication. See `sasl` Block below.
  final pulumi.Input<
    ClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl?
  >?
  sasl,

  /// Configuration block for specifying TLS client authentication. See `tls` Block below.
  final pulumi.Input<bool?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sasl':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl,
            Map<String, dynamic>
          >(sasl, (value) => value.toMap()),
      'tls': ?tls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasl: pulumi.decodeOptionalObjectInput(
        map['sasl'],
        ClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl
            .fromMap,
      ),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeBool),
    );
  }
}
