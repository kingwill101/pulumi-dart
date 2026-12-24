// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetastoreServiceNetworkConfigConsumer({
  /// (Output)
  /// The URI of the endpoint used to access the metastore service.
  final pulumi.Input<String?>? endpointUri,

  /// The subnetwork of the customer project from which an IP address is reserved and used as the Dataproc Metastore service's endpoint.
  /// It is accessible to hosts in the subnet and to all hosts in a subnet in the same region and same network.
  /// There must be at least one IP address available in the subnet's primary range. The subnet is specified in the following form:
  /// `projects/{projectNumber}/regions/{region_id}/subnetworks/{subnetwork_id}
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointUri': ?endpointUri,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
