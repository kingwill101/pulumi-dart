// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_policy_gkecluster_response.dart';
import 'response_policy_network_response.dart';

/// Result data returned by getResponsePolicy.
class const GetResponsePolicyResult({
  /// User-provided description for this Response Policy.
  final String? description,

  /// The list of Google Kubernetes Engine clusters to which this response policy is applied.
  final List<ResponsePolicyGKEClusterResponse>? gkeClusters,
  final String? kind,

  /// User labels.
  final Map<String, String>? labels,

  /// List of network names specifying networks to which this policy is applied.
  final List<ResponsePolicyNetworkResponse>? networks,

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
            ResponsePolicyGKEClusterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'labels': ?labels,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResponsePolicyNetworkResponse,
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
          ResponsePolicyGKEClusterResponse.fromMap,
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
          ResponsePolicyNetworkResponse.fromMap,
        ),
      ),
      responsePolicyName: pulumi.decodeOptional(
        map['responsePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
