// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthzPolicyTarget({
  /// Required when targeting forwarding rules and secure web proxy. Must not be specified when targeting Agent
  /// Gateway. All resources referenced by this policy and extensions must share the same load balancing scheme.
  /// For more information, refer to [Backend services overview](https://cloud.google.com/load-balancing/docs/backend-service).
  /// Possible values are: `INTERNAL_MANAGED`, `EXTERNAL_MANAGED`, `INTERNAL_SELF_MANAGED`.
  final pulumi.Input<String?>? loadBalancingScheme,

  /// A list of references to the Forwarding Rules or Secure Web Proxy Gateways or Agent Gateways on which this
  /// policy will be applied.
  final pulumi.Input<List<String>?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancingScheme': ?loadBalancingScheme,
      'resources': ?resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancingScheme: pulumi.decodeOptionalInput(
        map['loadBalancingScheme'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
