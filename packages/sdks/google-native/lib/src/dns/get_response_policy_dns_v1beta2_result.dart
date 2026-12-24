// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_policy_gkecluster_response_dns_v1beta2.dart';
import 'response_policy_network_response_dns_v1beta2.dart';

/// Result data returned by getResponsePolicy.
class const GetResponsePolicyDnsV1beta2Result({
  /// User-provided description for this Response Policy.
  final String? description,

  /// The list of Google Kubernetes Engine clusters to which this response policy is applied.
  final List<ResponsePolicyGKEClusterResponseDnsV1beta2>? gkeClusters,
  final String? kind,

  /// User labels.
  final Map<String, String>? labels,

  /// List of network names specifying networks to which this policy is applied.
  final List<ResponsePolicyNetworkResponseDnsV1beta2>? networks,

  /// User assigned name for this Response Policy.
  final String? responsePolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'gkeClusters': ?switch (gkeClusters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResponsePolicyGKEClusterResponseDnsV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'labels': ?labels,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResponsePolicyNetworkResponseDnsV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'responsePolicyName': ?responsePolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      gkeClusters: pulumi.decodeOptional(
        map['gkeClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          ResponsePolicyGKEClusterResponseDnsV1beta2.fromMap,
        ),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          ResponsePolicyNetworkResponseDnsV1beta2.fromMap,
        ),
      ),
      responsePolicyName: pulumi.decodeOptional(
        map['responsePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
