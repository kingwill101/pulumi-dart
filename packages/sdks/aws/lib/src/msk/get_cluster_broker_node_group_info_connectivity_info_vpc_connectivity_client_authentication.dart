// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_broker_node_group_info_connectivity_info_vpc_connectivity_client_authentication_sasl.dart';

class const GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthentication({
  /// SASL authentication configuration for VPC connectivity. See `sasl` Block for details.
  required final pulumi.Input<
    List<
      GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl
    >
  >
  sasls,

  /// Whether TLS authentication is enabled for VPC connectivity.
  required final pulumi.Input<bool> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sasls':
          pulumi.Input.mapInputValue<
            List<
              GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl
            >,
            List<Map<String, dynamic>>
          >(
            sasls,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tls': tls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasls: pulumi.decodeInput(
        map['sasls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl
              .fromMap,
        ),
      ),
      tls: pulumi.decodeInput(map['tls'], pulumi.decodeBool),
    );
  }
}
