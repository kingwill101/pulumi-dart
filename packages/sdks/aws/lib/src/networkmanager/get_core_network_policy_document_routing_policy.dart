// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_routing_policy_routing_policy_rule.dart';

class const GetCoreNetworkPolicyDocumentRoutingPolicy({
  /// Description of the routing policy.
  final pulumi.Input<String?>? routingPolicyDescription,

  /// Direction of the routing policy. Valid values: `inbound`, `outbound`.
  required final pulumi.Input<String> routingPolicyDirection,

  /// Name of the routing policy. Must be 1-100 alphanumeric characters.
  required final pulumi.Input<String> routingPolicyName,

  /// Priority number for the routing policy. Must be between 1 and 9999. Lower numbers are evaluated first.
  required final pulumi.Input<int> routingPolicyNumber,

  /// List of routing policy rules. Each rule defines match conditions and actions. Detailed below.
  required final pulumi.Input<
    List<GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRule>
  >
  routingPolicyRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'routingPolicyDescription': ?routingPolicyDescription,
      'routingPolicyDirection': routingPolicyDirection,
      'routingPolicyName': routingPolicyName,
      'routingPolicyNumber': routingPolicyNumber,
      'routingPolicyRules':
          pulumi.Input.mapInputValue<
            List<GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRule>,
            List<Map<String, dynamic>>
          >(
            routingPolicyRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      routingPolicyDescription: pulumi.decodeOptionalInput(
        map['routingPolicyDescription'],
        pulumi.decodeString,
      ),
      routingPolicyDirection: pulumi.decodeInput(
        map['routingPolicyDirection'],
        pulumi.decodeString,
      ),
      routingPolicyName: pulumi.decodeInput(
        map['routingPolicyName'],
        pulumi.decodeString,
      ),
      routingPolicyNumber: pulumi.decodeInput(
        map['routingPolicyNumber'],
        pulumi.decodeInt,
      ),
      routingPolicyRules: pulumi.decodeInput(
        map['routingPolicyRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRule.fromMap,
        ),
      ),
    );
  }
}
