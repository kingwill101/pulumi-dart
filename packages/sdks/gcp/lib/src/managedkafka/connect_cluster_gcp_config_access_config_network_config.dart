// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectClusterGcpConfigAccessConfigNetworkConfig({
  /// (Optional, Deprecated)
  /// Additional subnets may be specified. They may be in another region, but must be in the same VPC network. The Connect workers can communicate with network endpoints in either the primary or additional subnets.
  ///
  /// &gt; **Warning:** `additionalSubnets` is deprecated and will be removed in a future major release. Managed Kafka Connect clusters can now reach any endpoint accessible from the primary subnet without the need to define additional subnets. Please see https://cloud.google.com/managed-service-for-apache-kafka/docs/connect-cluster/create-connect-cluster#worker-subnet for more information.
  final pulumi.Input<List<String>?>? additionalSubnets,

  /// Additional DNS domain names from the subnet's network to be made visible to the Connect Cluster. When using MirrorMaker2, it's necessary to add the bootstrap address's dns domain name of the target cluster to make it visible to the connector. For example: my-kafka-cluster.us-central1.managedkafka.my-project.cloud.goog
  final pulumi.Input<List<String>?>? dnsDomainNames,

  /// VPC subnet to make available to the Kafka Connect cluster. Structured like: projects/{project}/regions/{region}/subnetworks/{subnet_id}. It is used to create a Private Service Connect (PSC) interface for the Kafka Connect workers. It must be located in the same region as the Kafka Connect cluster. The CIDR range of the subnet must be within the IPv4 address ranges for private networks, as specified in RFC 1918. The primary subnet CIDR range must have a minimum size of /22 (1024 addresses).
  required final pulumi.Input<String> primarySubnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalSubnets': ?additionalSubnets,
      'dnsDomainNames': ?dnsDomainNames,
      'primarySubnet': primarySubnet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalSubnets: pulumi.decodeOptionalInput(
        map['additionalSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsDomainNames: pulumi.decodeOptionalInput(
        map['dnsDomainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      primarySubnet: pulumi.decodeInput(
        map['primarySubnet'],
        pulumi.decodeString,
      ),
    );
  }
}
