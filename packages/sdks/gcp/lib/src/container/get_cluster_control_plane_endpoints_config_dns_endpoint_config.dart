// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterControlPlaneEndpointsConfigDnsEndpointConfig({
  /// Controls whether user traffic is allowed over this endpoint. Note that GCP-managed services may still use the endpoint even if this is false.
  required final pulumi.Input<bool> allowExternalTraffic,

  /// Controls whether the k8s certs auth is allowed via dns.
  required final pulumi.Input<bool> enableK8sCertsViaDns,

  /// Controls whether the k8s token auth is allowed via dns.
  required final pulumi.Input<bool> enableK8sTokensViaDns,

  /// The cluster's DNS endpoint.
  required final pulumi.Input<String> endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowExternalTraffic': allowExternalTraffic,
      'enableK8sCertsViaDns': enableK8sCertsViaDns,
      'enableK8sTokensViaDns': enableK8sTokensViaDns,
      'endpoint': endpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowExternalTraffic: pulumi.decodeInput(
        map['allowExternalTraffic'],
        pulumi.decodeBool,
      ),
      enableK8sCertsViaDns: pulumi.decodeInput(
        map['enableK8sCertsViaDns'],
        pulumi.decodeBool,
      ),
      enableK8sTokensViaDns: pulumi.decodeInput(
        map['enableK8sTokensViaDns'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
    );
  }
}
