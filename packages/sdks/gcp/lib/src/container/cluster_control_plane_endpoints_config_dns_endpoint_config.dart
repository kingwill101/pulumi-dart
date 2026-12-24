// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterControlPlaneEndpointsConfigDnsEndpointConfig({
  /// Controls whether user traffic is allowed over this endpoint. Note that GCP-managed services may still use the endpoint even if this is false.
  final pulumi.Input<bool?>? allowExternalTraffic,

  /// Controls whether the k8s certs auth is allowed via Dns.
  final pulumi.Input<bool?>? enableK8sCertsViaDns,

  /// Controls whether the k8s token auth is allowed via Dns.
  final pulumi.Input<bool?>? enableK8sTokensViaDns,

  /// The cluster's DNS endpoint.
  final pulumi.Input<String?>? endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowExternalTraffic': ?allowExternalTraffic,
      'enableK8sCertsViaDns': ?enableK8sCertsViaDns,
      'enableK8sTokensViaDns': ?enableK8sTokensViaDns,
      'endpoint': ?endpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowExternalTraffic: pulumi.decodeOptionalInput(
        map['allowExternalTraffic'],
        pulumi.decodeBool,
      ),
      enableK8sCertsViaDns: pulumi.decodeOptionalInput(
        map['enableK8sCertsViaDns'],
        pulumi.decodeBool,
      ),
      enableK8sTokensViaDns: pulumi.decodeOptionalInput(
        map['enableK8sTokensViaDns'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
