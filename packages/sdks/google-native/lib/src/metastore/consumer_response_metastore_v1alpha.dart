// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information of the customer's network configurations.
class const ConsumerResponseMetastoreV1alpha({
  /// The location of the endpoint URI. Format: projects/{project}/locations/{location}.
  required final pulumi.Input<String> endpointLocation,

  /// The URI of the endpoint used to access the metastore service.
  required final pulumi.Input<String> endpointUri,

  /// Immutable. The subnetwork of the customer project from which an IP address is reserved and used as the Dataproc Metastore service's endpoint. It is accessible to hosts in the subnet and to all hosts in a subnet in the same region and same network. There must be at least one IP address available in the subnet's primary range. The subnet is specified in the following form:projects/{project_number}/regions/{region_id}/subnetworks/{subnetwork_id}
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointLocation': endpointLocation,
      'endpointUri': endpointUri,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointLocation: pulumi.decodeInput(
        map['endpointLocation'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
