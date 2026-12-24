// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServicePerimetersServicePerimeterStatusIngressPolicyIngressFromSourcePscEndpoint({
  /// The full resource name of the global forwarding rule that identifies a Private Service Connect endpoint.
  /// Forwarding rule format: `//compute.googleapis.com/projects/{PROJECT_ID}/global/forwardingRules/{FORWARDING_RULE_ID}`.
  final pulumi.Input<String?>? forwardingRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'forwardingRule': ?forwardingRule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardingRule: pulumi.decodeOptionalInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
    );
  }
}
