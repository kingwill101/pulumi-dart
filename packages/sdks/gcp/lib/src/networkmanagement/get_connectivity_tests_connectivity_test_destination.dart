// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectivityTestsConnectivityTestDestination({
  /// A Cloud SQL instance URI.
  required final pulumi.Input<String> cloudSqlInstance,

  /// Forwarding rule URI. Forwarding rules are frontends for load balancers,
  /// PSC endpoints, and Protocol Forwarding.
  required final pulumi.Input<String> forwardingRule,

  /// A DNS endpoint of Google Kubernetes Engine cluster control plane.
  required final pulumi.Input<String> fqdn,

  /// A cluster URI for Google Kubernetes Engine cluster control plane.
  required final pulumi.Input<String> gkeMasterCluster,

  /// A [GKE Pod](https://cloud.google.com/kubernetes-engine/docs/concepts/pod) URI.
  required final pulumi.Input<String> gkePod,

  /// A Compute Engine instance URI.
  required final pulumi.Input<String> instance,

  /// The IP address of the endpoint.
  required final pulumi.Input<String> ipAddress,

  /// A VPC network URI.
  required final pulumi.Input<String> network,

  /// Type of the network where the endpoint is located.
  required final pulumi.Input<String> networkType,

  /// The IP protocol port of the endpoint.
  required final pulumi.Input<int> port,

  /// Project ID where the endpoint is located.
  required final pulumi.Input<String> projectId,

  /// A Redis Cluster URI.
  required final pulumi.Input<String> redisCluster,

  /// A Redis Instance URI.
  required final pulumi.Input<String> redisInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstance': cloudSqlInstance,
      'forwardingRule': forwardingRule,
      'fqdn': fqdn,
      'gkeMasterCluster': gkeMasterCluster,
      'gkePod': gkePod,
      'instance': instance,
      'ipAddress': ipAddress,
      'network': network,
      'networkType': networkType,
      'port': port,
      'projectId': projectId,
      'redisCluster': redisCluster,
      'redisInstance': redisInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlInstance: pulumi.decodeInput(
        map['cloudSqlInstance'],
        pulumi.decodeString,
      ),
      forwardingRule: pulumi.decodeInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      gkeMasterCluster: pulumi.decodeInput(
        map['gkeMasterCluster'],
        pulumi.decodeString,
      ),
      gkePod: pulumi.decodeInput(map['gkePod'], pulumi.decodeString),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkType: pulumi.decodeInput(map['networkType'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      redisCluster: pulumi.decodeInput(
        map['redisCluster'],
        pulumi.decodeString,
      ),
      redisInstance: pulumi.decodeInput(
        map['redisInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
