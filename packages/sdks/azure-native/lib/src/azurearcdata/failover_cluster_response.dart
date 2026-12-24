// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_ipaddress_information_response.dart';

/// Failover Cluster Instance properties.
class const FailoverClusterResponse({
  /// The IP addresses and subnet masks associated with the SQL Failover Cluster Instance on this host.
  required final pulumi.Input<List<HostIPAddressInformationResponse>>
  hostIPAddresses,

  /// The host names which are part of the SQL FCI resource group.
  required final pulumi.Input<List<String>> hostNames,

  /// The GUID of the SQL Server's underlying Failover Cluster.
  required final pulumi.Input<String> id,

  /// The network name to connect to the SQL FCI.
  required final pulumi.Input<String> networkName,

  /// The ARM IDs of the Arc SQL Server resources, belonging to the current server's Failover cluster.
  required final pulumi.Input<List<String>> sqlInstanceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostIPAddresses':
          pulumi.Input.mapInputValue<
            List<HostIPAddressInformationResponse>,
            List<Map<String, dynamic>>
          >(
            hostIPAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  HostIPAddressInformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostNames': hostNames,
      'id': id,
      'networkName': networkName,
      'sqlInstanceIds': sqlInstanceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostIPAddresses: pulumi.decodeInput(
        map['hostIPAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          HostIPAddressInformationResponse.fromMap,
        ),
      ),
      hostNames: pulumi.decodeInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      networkName: pulumi.decodeInput(map['networkName'], pulumi.decodeString),
      sqlInstanceIds: pulumi.decodeInput(
        map['sqlInstanceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
