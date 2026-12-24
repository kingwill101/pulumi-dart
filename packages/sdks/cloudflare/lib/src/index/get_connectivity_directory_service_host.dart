// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_directory_service_host_network.dart';
import 'get_connectivity_directory_service_host_resolver_network.dart';

class const GetConnectivityDirectoryServiceHost({
  required final pulumi.Input<String> hostname,
  required final pulumi.Input<String> ipv4,
  required final pulumi.Input<String> ipv6,
  required final pulumi.Input<GetConnectivityDirectoryServiceHostNetwork>
  network,
  required final pulumi.Input<
    GetConnectivityDirectoryServiceHostResolverNetwork
  >
  resolverNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'ipv4': ipv4,
      'ipv6': ipv6,
      'network':
          pulumi.Input.mapInputValue<
            GetConnectivityDirectoryServiceHostNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'resolverNetwork':
          pulumi.Input.mapInputValue<
            GetConnectivityDirectoryServiceHostResolverNetwork,
            Map<String, dynamic>
          >(resolverNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      ipv4: pulumi.decodeInput(map['ipv4'], pulumi.decodeString),
      ipv6: pulumi.decodeInput(map['ipv6'], pulumi.decodeString),
      network: pulumi.decodeObjectInput(
        map['network'],
        GetConnectivityDirectoryServiceHostNetwork.fromMap,
      ),
      resolverNetwork: pulumi.decodeObjectInput(
        map['resolverNetwork'],
        GetConnectivityDirectoryServiceHostResolverNetwork.fromMap,
      ),
    );
  }
}
