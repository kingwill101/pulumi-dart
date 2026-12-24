// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_connection_monitor_endpoint_filter.dart';

class const NetworkConnectionMonitorEndpoint({
  /// The IP address or domain name of the Network Connection Monitor endpoint.
  final pulumi.Input<String?>? address,

  /// The test coverage for the Network Connection Monitor endpoint. Possible values are `AboveAverage`, `Average`, `BelowAverage`, `Default`, `Full` and `Low`.
  final pulumi.Input<String?>? coverageLevel,

  /// A list of IPv4/IPv6 subnet masks or IPv4/IPv6 IP addresses to be excluded to the Network Connection Monitor endpoint.
  final pulumi.Input<List<String>?>? excludedIpAddresses,

  /// A `filter` block as defined below.
  final pulumi.Input<NetworkConnectionMonitorEndpointFilter?>? filter,

  /// A list of IPv4/IPv6 subnet masks or IPv4/IPv6 IP addresses to be included to the Network Connection Monitor endpoint.
  final pulumi.Input<List<String>?>? includedIpAddresses,

  /// The name of the endpoint for the Network Connection Monitor .
  required final pulumi.Input<String> name,

  /// The resource ID which is used as the endpoint by the Network Connection Monitor.
  final pulumi.Input<String?>? targetResourceId,

  /// The endpoint type of the Network Connection Monitor. Possible values are `AzureArcVM`, `AzureSubnet`, `AzureVM`, `AzureVNet`, `ExternalAddress`, `MMAWorkspaceMachine` and `MMAWorkspaceNetwork`.
  final pulumi.Input<String?>? targetResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'coverageLevel': ?coverageLevel,
      'excludedIpAddresses': ?excludedIpAddresses,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConnectionMonitorEndpointFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'includedIpAddresses': ?includedIpAddresses,
      'name': name,
      'targetResourceId': ?targetResourceId,
      'targetResourceType': ?targetResourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      coverageLevel: pulumi.decodeOptionalInput(
        map['coverageLevel'],
        pulumi.decodeString,
      ),
      excludedIpAddresses: pulumi.decodeOptionalInput(
        map['excludedIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        NetworkConnectionMonitorEndpointFilter.fromMap,
      ),
      includedIpAddresses: pulumi.decodeOptionalInput(
        map['includedIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetResourceId: pulumi.decodeOptionalInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      targetResourceType: pulumi.decodeOptionalInput(
        map['targetResourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
