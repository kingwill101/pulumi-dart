// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectivityTestDestination({
  /// A Cloud SQL instance URI.
  final pulumi.Input<String?>? cloudSqlInstance,

  /// Forwarding rule URI. Forwarding rules are frontends for load balancers,
  /// PSC endpoints, and Protocol Forwarding.
  final pulumi.Input<String?>? forwardingRule,

  /// A DNS endpoint of Google Kubernetes Engine cluster control plane.
  /// Requires gkeMasterCluster to be set, can't be used simultaneoulsly with
  /// ipAddress or network. Applicable only to destination endpoint.
  final pulumi.Input<String?>? fqdn,

  /// A cluster URI for Google Kubernetes Engine cluster control plane.
  final pulumi.Input<String?>? gkeMasterCluster,

  /// A [GKE Pod](https://cloud.google.com/kubernetes-engine/docs/concepts/pod) URI.
  final pulumi.Input<String?>? gkePod,

  /// A Compute Engine instance URI.
  final pulumi.Input<String?>? instance,

  /// The IP address of the endpoint, which can be an external or internal IP.
  final pulumi.Input<String?>? ipAddress,

  /// A VPC network URI.
  final pulumi.Input<String?>? network,

  /// For source endpoints, type of the network where the endpoint is located. Not relevant for destination endpoints.
  /// Possible values are: `GCP_NETWORK`, `NON_GCP_NETWORK`, `INTERNET`.
  final pulumi.Input<String?>? networkType,

  /// The IP protocol port of the endpoint. Only applicable when protocol is
  /// TCP or UDP.
  final pulumi.Input<int?>? port,

  /// Project ID where the endpoint is located.
  /// The project ID can be derived from the URI if you provide a endpoint or
  /// network URI.
  /// The following are two cases where you may need to provide the project ID:
  /// 1. Only the IP address is specified, and the IP address is within a Google
  /// Cloud project.
  /// 2. When you are using Shared VPC and the IP address that you provide is
  /// from the service project. In this case, the network that the IP address
  /// resides in is defined in the host project.
  final pulumi.Input<String?>? projectId,

  /// A Redis Cluster URI.
  final pulumi.Input<String?>? redisCluster,

  /// A Redis Instance URI.
  final pulumi.Input<String?>? redisInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstance': ?cloudSqlInstance,
      'forwardingRule': ?forwardingRule,
      'fqdn': ?fqdn,
      'gkeMasterCluster': ?gkeMasterCluster,
      'gkePod': ?gkePod,
      'instance': ?instance,
      'ipAddress': ?ipAddress,
      'network': ?network,
      'networkType': ?networkType,
      'port': ?port,
      'projectId': ?projectId,
      'redisCluster': ?redisCluster,
      'redisInstance': ?redisInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlInstance: pulumi.decodeOptionalInput(
        map['cloudSqlInstance'],
        pulumi.decodeString,
      ),
      forwardingRule: pulumi.decodeOptionalInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      gkeMasterCluster: pulumi.decodeOptionalInput(
        map['gkeMasterCluster'],
        pulumi.decodeString,
      ),
      gkePod: pulumi.decodeOptionalInput(map['gkePod'], pulumi.decodeString),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      redisCluster: pulumi.decodeOptionalInput(
        map['redisCluster'],
        pulumi.decodeString,
      ),
      redisInstance: pulumi.decodeOptionalInput(
        map['redisInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
