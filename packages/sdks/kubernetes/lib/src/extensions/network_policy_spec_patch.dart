// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector_patch.dart';
import 'network_policy_egress_rule_patch.dart';
import 'network_policy_ingress_rule_patch.dart';

/// DEPRECATED 1.9 - This group version of NetworkPolicySpec is deprecated by networking/v1/NetworkPolicySpec.
class const NetworkPolicySpecPatch({
  /// List of egress rules to be applied to the selected pods. Outgoing traffic is allowed if there are no NetworkPolicies selecting the pod (and cluster policy otherwise allows the traffic), OR if the traffic matches at least one egress rule across all of the NetworkPolicy objects whose podSelector matches the pod. If this field is empty then this NetworkPolicy limits all outgoing traffic (and serves solely to ensure that the pods it selects are isolated by default). This field is beta-level in 1.8
  final pulumi.Input<List<NetworkPolicyEgressRulePatch>?>? egress,

  /// List of ingress rules to be applied to the selected pods. Traffic is allowed to a pod if there are no NetworkPolicies selecting the pod OR if the traffic source is the pod's local node, OR if the traffic matches at least one ingress rule across all of the NetworkPolicy objects whose podSelector matches the pod. If this field is empty then this NetworkPolicy does not allow any traffic (and serves solely to ensure that the pods it selects are isolated by default).
  final pulumi.Input<List<NetworkPolicyIngressRulePatch>?>? ingress,

  /// Selects the pods to which this NetworkPolicy object applies.  The array of ingress rules is applied to any pods selected by this field. Multiple network policies can select the same set of pods.  In this case, the ingress rules for each are combined additively. This field is NOT optional and follows standard label selector semantics. An empty podSelector matches all pods in this namespace.
  final pulumi.Input<LabelSelectorPatch?>? podSelector,

  /// List of rule types that the NetworkPolicy relates to. Valid options are "Ingress", "Egress", or "Ingress,Egress". If this field is not specified, it will default based on the existence of Ingress or Egress rules; policies that contain an Egress section are assumed to affect Egress, and all policies (whether or not they contain an Ingress section) are assumed to affect Ingress. If you want to write an egress-only policy, you must explicitly specify policyTypes [ "Egress" ]. Likewise, if you want to write a policy that specifies that no egress is allowed, you must specify a policyTypes value that include "Egress" (since such a policy would not include an Egress section and would otherwise default to just [ "Ingress" ]). This field is beta-level in 1.8
  final pulumi.Input<List<String>?>? policyTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egress':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkPolicyEgressRulePatch>,
            List<Map<String, dynamic>>
          >(
            egress,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkPolicyEgressRulePatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkPolicyIngressRulePatch>,
            List<Map<String, dynamic>>
          >(
            ingress,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkPolicyIngressRulePatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podSelector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(podSelector, (value) => value.toMap()),
      'policyTypes': ?policyTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egress: pulumi.decodeOptionalInput(
        map['egress'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkPolicyEgressRulePatch.fromMap,
        ),
      ),
      ingress: pulumi.decodeOptionalInput(
        map['ingress'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkPolicyIngressRulePatch.fromMap,
        ),
      ),
      podSelector: pulumi.decodeOptionalObjectInput(
        map['podSelector'],
        LabelSelectorPatch.fromMap,
      ),
      policyTypes: pulumi.decodeOptionalInput(
        map['policyTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
