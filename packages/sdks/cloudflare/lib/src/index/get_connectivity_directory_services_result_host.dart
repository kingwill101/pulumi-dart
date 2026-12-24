// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_directory_services_result_host_network.dart';
import 'get_connectivity_directory_services_result_host_resolver_network.dart';

class const GetConnectivityDirectoryServicesResultHost({
  required final pulumi.Input<String> hostname,
  required final pulumi.Input<String> ipv4,
  required final pulumi.Input<String> ipv6,
  required final pulumi.Input<GetConnectivityDirectoryServicesResultHostNetwork>
  network,
  required final pulumi.Input<
    GetConnectivityDirectoryServicesResultHostResolverNetwork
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
            GetConnectivityDirectoryServicesResultHostNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'resolverNetwork':
          pulumi.Input.mapInputValue<
            GetConnectivityDirectoryServicesResultHostResolverNetwork,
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
        GetConnectivityDirectoryServicesResultHostNetwork.fromMap,
      ),
      resolverNetwork: pulumi.decodeObjectInput(
        map['resolverNetwork'],
        GetConnectivityDirectoryServicesResultHostResolverNetwork.fromMap,
      ),
    );
  }
}
