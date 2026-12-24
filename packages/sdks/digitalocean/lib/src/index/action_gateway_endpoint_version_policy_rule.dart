// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGatewayEndpointVersionPolicyRule({
  /// One of `allow`, `ask`, or `deny`.
  required final pulumi.Input<String> action,

  /// Argument values a call must match for the rule to apply, keyed by argument name.
  final pulumi.Input<Map<String, String>?>? match,

  /// A tool slug, optionally pinned as `&lt;tool_slug&gt;@&lt;version&gt;`, or `toolbelt:&lt;name&gt;@&lt;version&gt;`.
  required final pulumi.Input<String> tool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'match': ?match, 'tool': tool};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      match: pulumi.decodeOptionalInput(
        map['match'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tool: pulumi.decodeInput(map['tool'], pulumi.decodeString),
    );
  }
}
