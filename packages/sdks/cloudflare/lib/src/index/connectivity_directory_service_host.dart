// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_directory_service_host_network.dart';
import 'connectivity_directory_service_host_resolver_network.dart';

class const ConnectivityDirectoryServiceHost({
  final pulumi.Input<String?>? hostname,
  final pulumi.Input<String?>? ipv4,
  final pulumi.Input<String?>? ipv6,
  final pulumi.Input<ConnectivityDirectoryServiceHostNetwork?>? network,
  final pulumi.Input<ConnectivityDirectoryServiceHostResolverNetwork?>?
  resolverNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': ?hostname,
      'ipv4': ?ipv4,
      'ipv6': ?ipv6,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityDirectoryServiceHostNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'resolverNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityDirectoryServiceHostResolverNetwork,
            Map<String, dynamic>
          >(resolverNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      ipv4: pulumi.decodeOptionalInput(map['ipv4'], pulumi.decodeString),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeString),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        ConnectivityDirectoryServiceHostNetwork.fromMap,
      ),
      resolverNetwork: pulumi.decodeOptionalObjectInput(
        map['resolverNetwork'],
        ConnectivityDirectoryServiceHostResolverNetwork.fromMap,
      ),
    );
  }
}
