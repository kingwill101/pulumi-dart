// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_policy_gkecluster_dns_v1beta2.dart';
import 'response_policy_network_dns_v1beta2.dart';

/// {@template pulumi_dns_v1beta2_response_policy_args_doc}
/// The set of arguments for ResponsePolicy.
/// {@endtemplate}
/// {@macro pulumi_dns_v1beta2_response_policy_args_doc}
class const ResponsePolicyArgs({
  /// For mutating operation requests only. An optional identifier specified by the client. Must be unique for operation resources in the Operations collection.
  final pulumi.Input<String?>? clientOperationId,

  /// User-provided description for this Response Policy.
  final pulumi.Input<String?>? description,

  /// The list of Google Kubernetes Engine clusters to which this response policy is applied.
  final pulumi.Input<List<ResponsePolicyGKEClusterDnsV1beta2>?>? gkeClusters,
  final pulumi.Input<String?>? kind,

  /// User labels.
  final pulumi.Input<Map<String, String>?>? labels,

  /// List of network names specifying networks to which this policy is applied.
  final pulumi.Input<List<ResponsePolicyNetworkDnsV1beta2>?>? networks,
  final pulumi.Input<String?>? project,

  /// User assigned name for this Response Policy.
  final pulumi.Input<String?>? responsePolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientOperationId': ?clientOperationId,
      'description': ?description,
      'gkeClusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResponsePolicyGKEClusterDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            gkeClusters,
            (value) =>
                pulumi.Input.encodeList<
                  ResponsePolicyGKEClusterDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
      'labels': ?labels,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResponsePolicyNetworkDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  ResponsePolicyNetworkDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'responsePolicyName': ?responsePolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientOperationId: pulumi.decodeOptionalInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      gkeClusters: pulumi.decodeOptionalInput(
        map['gkeClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          ResponsePolicyGKEClusterDnsV1beta2.fromMap,
        ),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          ResponsePolicyNetworkDnsV1beta2.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      responsePolicyName: pulumi.decodeOptionalInput(
        map['responsePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
