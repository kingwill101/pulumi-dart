// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRuleAction({
  /// Set of routing policy names to associate when the conditions match.
  required final pulumi.Input<List<String>> associateRoutingPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associateRoutingPolicies': associateRoutingPolicies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associateRoutingPolicies: pulumi.decodeInput(
        map['associateRoutingPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
